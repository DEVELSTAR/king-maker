require "test_helper"

class GoalManagementFlowTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  test "should see active goal and today's tasks on dashboard" do
    get root_path
    assert_response :success

    # Check for Goal Title (Goal One) from fixture
    assert_select ".card-header", text: /Get Fit/
    assert_select "p", text: /Health is wealth/

    # Check for Everyday Task
    assert_select "strong", text: "Morning Jog"

    # Check for Specific Date Task (set to today)
    assert_select "strong", text: "Dentist Appointment"

    # Check for Everyday Not-To-Do
    assert_select "li", text: "No Sugar"

    # Check for Specific Date Not-To-Do (set to today)
    assert_select "li", text: "No Soda"
  end

  test "should NOT see future tasks on dashboard" do
    get root_path
    assert_response :success

    # "Future Event" is task :four set to 5 days later
    assert_select "strong", text: "Future Event", count: 0

    # "Future Abstinence" is not_to_do :three set to 7 days later
    assert_select "li", text: "Future Abstinence", count: 0
  end

  test "can create a new task with specific dates" do
    goal = goals(:one)

    get new_goal_task_path(goal)
    assert_response :success

    assert_difference("Task.count") do
      post goal_tasks_path(goal), params: {
        task: {
          title: "New Specific Task",
          is_everyday: "0",
          specific_dates: [ Date.current.to_s, (Date.current + 2.days).to_s ]
        }
      }
    end

    assert_redirected_to goal_path(goal)
    follow_redirect!
    assert_response :success

    # Verify it was created with correct attributes
    task = Task.last
    assert_equal "New Specific Task", task.title
    assert_not task.is_everyday, "Task should not be everyday"
    assert_equal 2, task.specific_dates.count
  end

  test "can create a task for specific days of week" do
    goal = goals(:one)

    post goal_tasks_path(goal), params: {
      task: {
        title: "Weekly Meeting",
        is_everyday: "false",
        specific_days: [ "1", "3" ] # Monday, Wednesday
      }
    }

    task = Task.last
    assert_equal "Weekly Meeting", task.title
    assert_not task.is_everyday
    assert_includes task.specific_days, 1
    assert_includes task.specific_days, 3
  end

  test "can create a new not-to-do with everyday frequency" do
    goal = goals(:one)

    get new_goal_not_to_do_path(goal)
    assert_response :success

    assert_difference("NotToDo.count") do
      post goal_not_to_dos_path(goal), params: {
        not_to_do: {
          title: "No Social Media",
          is_everyday: "1"
        }
      }
    end

    assert_redirected_to goal_path(goal)
    follow_redirect!
    assert_select "strong", text: "No Social Media"
  end

  test "cannot create task without frequency" do
    goal = goals(:one)

    assert_no_difference("Task.count") do
      post goal_tasks_path(goal), params: {
        task: {
          title: "Invalid Task",
          is_everyday: false,
          specific_dates: []
        }
      }
    end

    # Controller redirects on failure with alert
    assert_redirected_to goal_path(goal)
    follow_redirect!
    assert_select "div.alert", text: /Please select/
  end

  test "cannot create not-to-do without frequency" do
    goal = goals(:one)

    assert_no_difference("NotToDo.count") do
      post goal_not_to_dos_path(goal), params: {
        not_to_do: {
          title: "Invalid Habit",
          is_everyday: false,
          specific_dates: []
        }
      }
    end

    assert_redirected_to goal_path(goal)
    follow_redirect!
    assert_select "div.alert", text: /Please select/
  end

  test "can complete a nested task" do
    goal = goals(:one)
    parent_task = tasks(:one)
    # Create child task manually since fixture is gone
    child_task = Task.create!(title: "Child Task", goal: goal, parent: parent_task, is_everyday: true)

    assert_difference("DailyStatus.count") do
      post daily_statuses_path, params: {
        daily_status: {
          task_id: child_task.id,
          goal_id: goal.id,
          status: "completed",
          date: Date.current
        }
      }
    end

    assert_redirected_to authenticated_root_path
    assert_equal "completed", DailyStatus.last.status
  end

  test "can create nested subtasks via parent update" do
    goal = goals(:one)
    task = tasks(:one)

    assert_difference("Task.count", 1) do
      patch goal_task_path(goal, task), params: {
        task: {
          title: task.title,
          sub_tasks_attributes: {
            "0" => { title: "New Nested Task", is_everyday: "1" }
          }
        }
      }
    end

    assert_redirected_to goal_path(goal)
    child = Task.last
    assert_equal "New Nested Task", child.title
    assert_equal task.id, child.parent_id
  end
end

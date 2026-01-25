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

  test "can complete a subtask" do
    goal = goals(:one)
    task = tasks(:one)
    sub_task = sub_tasks(:one) # "Pack Gear", everyday

    # Verify incomplete initially
    assert_not sub_task.is_completed

    patch goal_task_sub_task_path(goal, task, sub_task), params: {
      sub_task: { is_completed: "true" }
    }

    assert_redirected_to root_path
    sub_task.reload
    assert sub_task.is_completed
  end

  test "can create and delete subtask" do
    goal = goals(:one)
    task = tasks(:one)

    # Create SubTask
    assert_difference("SubTask.count") do
      post goal_task_sub_tasks_path(goal, task), params: {
        sub_task: {
          title: "New SubTask",
          is_everyday: "1"
        }
      }
    end

    assert_redirected_to root_path # Dashboard inline creation redirects back

    # Verify created
    sub_task = SubTask.last
    assert_equal "New SubTask", sub_task.title

    # Delete SubTask
    assert_difference("SubTask.count", -1) do
      delete goal_task_sub_task_path(goal, task, sub_task)
    end

    assert_redirected_to root_path
  end
end

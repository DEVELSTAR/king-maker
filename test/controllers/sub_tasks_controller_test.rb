require "test_helper"

class SubTasksControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
    @goal = goals(:one)
    @task = tasks(:one)
    @sub_task = sub_tasks(:one)
  end

  test "should create sub_task" do
    assert_difference("SubTask.count") do
      post goal_task_sub_tasks_url(@goal, @task), params: { sub_task: { title: "New Sub Task", is_everyday: true } }
    end

    assert_redirected_to root_path # Assuming inline dashboard creation
  end

  test "should update sub_task" do
    patch goal_task_sub_task_url(@goal, @task, @sub_task), params: { sub_task: { title: "Updated Title" } }
    assert_redirected_to root_path # Redirects back (fallback to root)
    @sub_task.reload
    assert_equal "Updated Title", @sub_task.title
  end

  test "should destroy sub_task" do
    assert_difference("SubTask.count", -1) do
      delete goal_task_sub_task_url(@goal, @task, @sub_task)
    end

    assert_redirected_to root_path # Assuming dashboard deletion
  end
end

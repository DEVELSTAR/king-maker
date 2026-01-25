require "test_helper"

class TaskTest < ActiveSupport::TestCase
  def setup
    @goal = goals(:one)
    @task = @goal.tasks.build(title: "Gym", is_everyday: true)
  end

  test "should be valid with everyday frequency" do
    assert @task.valid?
  end

  test "should be valid with specific days" do
    @task.is_everyday = false
    @task.specific_days = [ 1, 3, 5 ] # Mon, Wed, Fri
    assert @task.valid?
  end

  test "should be valid with specific dates" do
    @task.is_everyday = false
    @task.specific_days = []
    @task.specific_dates = [ Date.today ]
    assert @task.valid?
  end

  test "should be invalid without any frequency" do
    @task.is_everyday = false
    @task.specific_days = []
    @task.specific_dates = []
    assert_not @task.valid?
    assert_includes @task.errors[:base], "Please select 'Every Day', specific days of the week, or specific dates."
  end

  test "should require a title" do
    @task.title = nil
    assert_not @task.valid?
  end
end

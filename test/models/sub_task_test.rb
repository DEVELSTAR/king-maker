require "test_helper"

class SubTaskTest < ActiveSupport::TestCase
  def setup
    @task = tasks(:one) # Assuming fixture exists
    @sub_task = @task.sub_tasks.build(title: "Warmup", is_everyday: true)
  end

  test "should be valid with everyday frequency" do
    assert @sub_task.valid?
  end

  test "should be valid with specific dates and everyday false" do
    @sub_task.is_everyday = false
    @sub_task.specific_dates = [ Date.current ]
    assert @sub_task.valid?
  end

  test "should be invalid without frequency" do
    @sub_task.is_everyday = false
    @sub_task.specific_dates = []
    assert_not @sub_task.valid?
    assert_includes @sub_task.errors[:base], "Please select 'Every Day', specific days of the week, or specific dates."
  end

  test "should require a title" do
    @sub_task.title = nil
    assert_not @sub_task.valid?
  end
end

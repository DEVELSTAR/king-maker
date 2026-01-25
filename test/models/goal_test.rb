require "test_helper"

class GoalTest < ActiveSupport::TestCase
  def setup
    @user = users(:one) # Assuming fixture
    @goal = @user.goals.build(
      title: "Lose Weight",
      motivation: "Health",
      start_date: Date.current,
      end_date: Date.current + 30.days,
      is_active: true
    )
  end

  test "should be valid" do
    assert @goal.valid?
  end

  test "should require motivation" do
    @goal.motivation = nil
    assert_not @goal.valid?
  end

  test "active scope should include current goals" do
    @goal.save
    assert_includes Goal.active, @goal
  end

  test "active scope should include future goals" do
    @goal.start_date = Date.current + 2.days
    @goal.end_date = Date.current + 32.days
    @goal.save
    assert_includes Goal.active, @goal
  end

  test "active scope should exclude past goals" do
    @goal.start_date = Date.current - 10.days
    @goal.end_date = Date.current - 1.day
    @goal.save
    assert_not_includes Goal.active, @goal
  end

  test "end date must be after start date" do
    @goal.end_date = @goal.start_date - 1.day
    assert_not @goal.valid?
  end
end

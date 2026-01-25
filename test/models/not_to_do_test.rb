require "test_helper"

class NotToDoTest < ActiveSupport::TestCase
  def setup
    @goal = goals(:one) # Assuming fixtures exist, otherwise I'll need to create one
    @not_to_do = @goal.not_to_dos.build(title: "Avoid Sweets", is_everyday: true)
  end

  test "should be valid with everyday frequency" do
    assert @not_to_do.valid?
  end

  test "should be valid with specific dates and everyday false" do
    @not_to_do.is_everyday = false
    @not_to_do.specific_dates = [ Date.current ]
    assert @not_to_do.valid?
  end

  test "should be invalid without frequency" do
    @not_to_do.is_everyday = false
    @not_to_do.specific_dates = []
    assert_not @not_to_do.valid?
    assert_includes @not_to_do.errors[:base], "Please select 'Every Day', specific days of the week, or specific dates."
  end

  test "should require a title" do
    @not_to_do.title = nil
    assert_not @not_to_do.valid?
  end
end

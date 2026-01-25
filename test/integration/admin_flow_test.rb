require "test_helper"

class AdminFlowTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @admin = User.create!(name: "Admin", email: "admin@test.com", password: "password", admin: true)
    @user = users(:one)
    @user.update!(admin: false)
  end

  test "admin can access user management" do
    sign_in @admin
    get admin_users_path
    assert_response :success
    assert_select "h1", "Manage Users"
  end

  test "regular user cannot access user management" do
    sign_in @user
    get admin_users_path
    assert_response :not_found
  end

  test "admin can create user" do
    sign_in @admin
    assert_difference("User.count") do
      post admin_users_path, params: {
        user: {
          name: "New User",
          email: "new@test.com",
          password: "password",
          password_confirmation: "password",
          admin: "0"
        }
      }
    end
    assert_redirected_to admin_users_path
  end
end

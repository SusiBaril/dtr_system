require "test_helper"

class AttendancesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  setup do
    @attendance = attendances(:one)
  end

  test "should get index" do
    get user_attendances_path
    assert_response :success
  end
end

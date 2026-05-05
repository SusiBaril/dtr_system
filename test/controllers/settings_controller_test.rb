require "test_helper"

class SettingsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  test "should get edit" do
    get edit_setting_path
    assert_response :success
  end

  test "should update setting" do
    patch setting_path, params: { setting: { target_hours: 400 } }
    assert_redirected_to root_path
  end
end

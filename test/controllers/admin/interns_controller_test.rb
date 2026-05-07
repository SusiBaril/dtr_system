require "test_helper"

class Admin::InternsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_interns_index_url
    assert_response :success
  end
end

require "test_helper"

class LevelsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do 
    sign_in users(:player)
  end

  test "should get index" do
    get levels_url
    assert_response :success
  end

  test "should get show for level 1" do
    get levels_url(levels(:level_one))
    assert_response :success
  end
end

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

  test "an unlocked level opens the game page" do
    get level_url(levels(:level_one))
    assert_response :success
    assert_select ".game-container"
  end

  test "a locked level redirects to the level list" do
    get level_url(levels(:level_two))
    assert_redirected_to levels_path
    assert_equal "This level is locked. Pass the previous level first.", flash[:alert]
  end
end

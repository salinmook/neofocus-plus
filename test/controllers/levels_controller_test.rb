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

  test "the won page shows hits and score of the latest game" do
    Score.create!(user: users(:player), level: levels(:level_one), hits: 9, score: 450)
    Score.create!(user: users(:player), level: levels(:level_one), hits: 12, score: 600)

    get won_level_url(levels(:level_one))
    assert_response :success
    assert_select ".stat-value", text: "12"
    assert_select ".stat-value", text: "600 Points"
  end

  test "the lost page shows hits and score of the latest game" do
    Score.create!(user: users(:player), level: levels(:level_one), hits: 4, score: 200)
    
    get lost_level_url(levels(:level_one))
    assert_response :success
    assert_select ".stat-value", text: "4"
    assert_select ".stat-value", text: "200 Points"
  end


end

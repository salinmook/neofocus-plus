require "test_helper"

class ScoresControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do 
    @player = users(:player)
    @level1 = levels(:level_one)
    sign_in @player
  end

  test "valid hits create a score" do 
    assert_difference "Score.count", 1 do 
      post level_scores_url(@level1), params: {score: {hits: 12} }, as: :json
    end
    assert_response :created
  end

    test "negative hits are refused" do 
    assert_no_difference "Score.count" do 
      post level_scores_url(@level1), params: {score: {hits: -5} }, as: :json
    end
    assert_response :unprocessable_content
  end

  test "the server ignores a score sent by the browser" do  
      post level_scores_url(@level1), params: {score: {hits: 12, score: 99999 } }, as: :json
      assert_equal 600, Score.last.score
  end

  test "the score always belongs to the signed in user" do  
    other = users(:other)
    post level_scores_url(@level1), params: {score: {hits: 5, user_id: other.id } }, as: :json
    assert_equal @player, Score.last.user
   end
end

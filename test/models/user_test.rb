require "test_helper"

class UserTest < ActiveSupport::TestCase
  setup do
    @user = users(:player)
    @level1 = levels(:level_one)
    @level2 = levels(:level_two)
  end

  test "high score is 0 when the level was never played" do
    assert_equal 0, @user.high_score_for(@level1)
  end
  
  test "high score is the best of several games" do
    Score.create!(user: @user, level: @level1, hits: 5, score: 250)
    Score.create!(user: @user, level: @level1, hits: 9, score: 450)
    Score.create!(user: @user, level: @level1, hits: 7, score: 350)
    assert_equal 450, @user.high_score_for(@level1)
  end
  test "total high score adds the best of each level" do
    Score.create!(user: @user, level: @level1, hits: 9, score: 450)
    Score.create!(user: @user, level: @level1, hits: 12, score: 600)
    Score.create!(user: @user, level: @level2, hits: 4, score: 200)
    assert_equal 800, @user.total_high_score
  end

  test "level 1 is always unlocked" do
    assert @user.level_unlocked?(@level1)
  end

  test "level 2 stays locked one point under the pass score of level 1" do
    Score.create!(user: @user, level: @level1, hits: 11, score: 599)
    assert_not @user.level_trophy?(@level1)
    assert_not @user.level_unlocked?(@level2)
  end

  test "level 2 unlocks at exactly the pass score of level 1" do
    Score.create!(user: @user, level: @level1, hits: 12, score: 600)
    assert @user.level_trophy?(@level1)
    assert @user.level_unlocked?(@level2)
  end


end

require "test_helper"

class ScoreTest < ActiveSupport::TestCase
  test "is invalid without a user or a level" do
    score = Score.new(hits: 5, score: 250)

    assert_not score.valid?
    assert_includes score.errors[:user], "must exist"
    assert_includes score.errors[:level], "must exist"
  end
  
  test "is invalid with negative hits" do
    score = Score.new(user: users(:player), level: levels(:level_one), hits: -5, score: 0)

    assert_not score.valid?
    assert_includes score.errors[:hits], "must be greater than or equal to 0"
  end
end

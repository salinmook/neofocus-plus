require "test_helper"

class LevelTest < ActiveSupport::TestCase
  test "is invalid without a level number" do
    level = Level.new(passing_hit: 12, time_limit: 50)

    assert_not level.valid?
    assert_includes level.errors[:level_number], "can't be blank"
  end

  test "is invalid with a duplicate level number" do
    level = Level.new(level_number: levels(:level_one).level_number, passing_hit: 12, time_limit: 50)

    assert_not level.valid?
    assert_includes level.errors[:level_number], "has already been taken"
  end

  test "is invalid without passing hit or time limit" do
    level = Level.new(level_number: 99)
    assert_not level.valid?
    assert_includes level.errors[:passing_hit], "can't be blank"
    assert_includes level.errors[:time_limit], "can't be blank"
  end

    
end


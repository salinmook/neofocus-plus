require "test_helper"

class LevelTest < ActiveSupport::TestCase
  test "is invalid without a level number" do
    level = Level.new(passing_hit: 12, time_limit: 50)

    assert_not level.valid?
    assert_includes level.errors[:level_number], "can't be blank"
  end
end

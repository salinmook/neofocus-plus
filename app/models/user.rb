class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :scores, dependent: :destroy

  AVATARS = (1..5).map { |i| "profile-avatar-#{i}" }
  validates :name, length: { maximum: 20 }
  validates :avatar, inclusion: { in: AVATARS }

  def high_score_for(level)
    return 0 unless level
    scores.where(level: level).maximum(:score) || 0
  end

  def total_high_score
    Level.all.sum { |level| high_score_for(level) }
  end

  def level_unlocked?(level)
    return true if level.level_number == 1

    previous_level = Level.find_by(level_number: level.level_number - 1)
    return false unless previous_level

    level_trophy?(previous_level)
  end

  def level_trophy?(level)
    high_score_for(level) >= level.passing_hit * 50
  end
end

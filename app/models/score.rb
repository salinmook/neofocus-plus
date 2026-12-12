class Score < ApplicationRecord
  belongs_to :user
  belongs_to :level

  validates :hits, presence: true,
                  numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validate :hits_within_time_limit

  private

  def hits_within_time_limit
    return if hits.nil? || level.nil?

    if hits > level.time_limit 
      errors.add(:hits, "cannot be more than #{level.time_limit}")
    end
  end
end

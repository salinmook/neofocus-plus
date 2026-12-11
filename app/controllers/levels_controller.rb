class LevelsController < ApplicationController
  def index
    @levels = Level.order(:level_number)
  end

  def show
    @level = Level.find(params[:id])

    unless current_user.level_unlocked?(@level)
      redirect_to levels_path, alert: "This level is locked. Pass the previous level first."
    end
  end

  def won
    @level = Level.find(params[:id])

    @score_record = current_user.scores
                                .where(level_id: @level.id)
                                .order(created_at: :desc)
                                .first

    @hits = @score_record&.hits || 0
    @score = @score_record&.score || (@hits * 50)

    @praises = [
      "Great job!",
      "Excellent!",
      "Amazing!",
      "You did it!",
      "Super Star!"
    ]

    @random_praise = @praises.sample
  end

  def lost
    @level = Level.find(params[:id])

    @score_record = current_user.scores
                                .where(level_id: @level.id)
                                .order(created_at: :desc)
                                .first

    @hits = @score_record&.hits || 0
    @score = @score_record&.score || (@hits * 50)

    @encouragement_messages = [
      "Almost there!",
      "Keep it up!",
      "Don't give up!",
      "Nice effort!",
      "Keep going!"
    ]

    @message = @encouragement_messages.sample
  end

end

class ScoresController < ApplicationController
skip_before_action :verify_authenticity_token, only: [:create]

    def create
        level = Level.find(params[:level_id])

        unless current_user.level_unlocked?(level)
            render json: { status: 'error', message: ['This level is locked'] }, status: :forbidden
            return
        end
        @score = Score.new(score_params)
        @score.user = current_user
        @score.level = level
        @score.score = @score.hits.to_i * 50

        if @score.save
            render json: { status: 'success', score: @score }, status: :created 
        else
            render json: { status: 'error', message: @score.errors.full_messages }, status: :unprocessable_entity
        end
    end


private

    def score_params
        params.require(:score).permit( :hits )
    end


end




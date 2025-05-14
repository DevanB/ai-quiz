class ResponsesController < ApplicationController
  inertia_share flash: -> { flash.to_hash }

  def create
    @quiz = Quiz.find(params[:quiz_id])
    @question = @quiz.questions.find_by(position: params[:question_id])

    @response = @quiz.responses.create(question: @question, selected_option: response_params[:selected_option])
    next_unanswered_question = @quiz.questions.where.not(id: @quiz.responses.select(:question_id)).first

    if next_unanswered_question.nil?
      @quiz.update!(status: "completed")
      return redirect_to end_quiz_url(@quiz), notice: "Answer saved"
    end

    redirect_to quiz_question_url(@quiz, next_unanswered_question.position), notice: "Answer saved" if @response.persisted?
  end

  private

  def response_params
    params.require(:response).permit(:selected_option)
  end
end

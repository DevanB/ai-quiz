class QuestionsController < ApplicationController
  before_action :set_question, only: :show

  inertia_share flash: -> { flash.to_hash }

  def show
    render inertia: "Question/Show", props: {
      total_questions: @quiz.questions.count,
      question: serialize_question(@question)
    }
  end

  private
    def set_question
      @quiz = Quiz.find_by(id: params[:quiz_id])
      return redirect_to quiz_index_url, alert: "Quiz not found." unless @quiz

      return redirect_to end_quiz_url(@quiz), alert: "Quiz already completed." if @quiz.status == "completed"

      @question = @quiz.questions.find_by(position: params[:id])

      if @question.nil? || @quiz.responses.exists?(question: @question) || @question != next_unanswered_question
        redirect_to quiz_question_url(@quiz, next_unanswered_question.position)
      end
    end

    def next_unanswered_question
      @quiz.questions.where.not(id: @quiz.responses.select(:question_id)).first
    end

    def serialize_question(question)
      question.as_json(only: [
        :id,
        :content,
        :options,
        :position
      ])
    end
end

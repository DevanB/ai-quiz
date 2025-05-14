class QuizController < ApplicationController
  before_action :set_quiz, only: %i[ show end ]

  inertia_share flash: -> { flash.to_hash }

  def index
    render inertia: "Quiz/Index"
  end

  def show
    return redirect_to end_quiz_url(@quiz) unless @quiz.status == "active"
    next_unanswered_question = @quiz.questions.where.not(id: @quiz.responses.select(:question_id)).first

    if next_unanswered_question.nil?
      @quiz.update!(status: "completed")
      return redirect_to end_quiz_url(@quiz)
    end

    redirect_to quiz_question_url(@quiz, next_unanswered_question.position)
  end

  def create
    @quiz = Quiz.create
    questions = generate_questions
    @quiz.questions.create!(questions)
    redirect_to quiz_question_url(@quiz, @quiz.questions.first.position), notice: "Quiz created. Good luck!"
  end

  def end
    score = @quiz.responses.where(correct: true).count
    total_questions = @quiz.questions.count
    questions = @quiz.questions.map do |question|
      response = @quiz.responses.find_by(question: question)
      question.as_json(only: [
        :id,
        :content,
        :correct_option,
        :position
      ]).merge(response.as_json(only: [
        :selected_option,
        :correct
      ]))
    end

    render inertia: "Quiz/End", props: {
      score: score,
      total_questions: total_questions,
      questions: questions
    }
  end

  private
    def generate_questions
      # @TODO: Generate questions from AI
      [
        {
          content: "What is the capital of France?",
          options: [ "Paris", "London", "Berlin", "Madrid" ],
          correct_option: "Paris"
        },
        {
          content: "Which planet is known as the Red Planet?",
          options: [ "Earth", "Mars", "Jupiter", "Saturn" ],
          correct_option: "Mars"
        },
        {
          content: "What is the square root of 16?",
          options: [ "2", "3", "4", "5" ],
          correct_option: "4"
        }
      ]
    end

    def set_quiz
      @quiz = Quiz.find(params[:id])
      redirect_to quiz_index_url, alert: "Quiz not found." unless @quiz
    end
end

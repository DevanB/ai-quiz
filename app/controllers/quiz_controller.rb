class QuizController < ApplicationController
  before_action :set_quiz, only: %i[ show end ]

  inertia_share flash: -> { flash.to_hash }

  # GET /quiz
  def index
    render inertia: "Quiz/Index"
  end

  # GET /quiz/1
  def show
    # 1. Check if quiz is completed
    # 2a. If completed, redirect to /quiz/#/end
    # 2b. If not completed, redirect to next question unanswered /quiz/#/questions/#
  end

  # POST /quiz
  def create
    # 1. Create a new quiz
    @quiz = Quiz.create

    # 2. Generate questions and assign to quiz
    question = generate_questions
    @quiz.questions.create(content: question[:content], options: question[:options], correct_option: question[:correct_option])

    # 3. Redirect to /quiz/#/questions/1 with flash
    redirect_to @quiz, notice: "Quiz was successfully created."
  end

  def end
    score = @quiz.responses.where(correct: true).count
    total_questions = @quiz.questions.count
    # TODO: gather all questions and response begin, send in props

    render Inertia: "Quiz/End", props: {
      score: score,
      total_questions: total_questions
    }
  end

  private
    def generate_questions
      {
        content: "What is the capital of France?",
        options: [ "Paris", "London", "Berlin", "Madrid" ],
        correct_option: "Paris"
      }
    end

    def set_quiz
      @quiz = Quiz.find(params[:id])
    end

    def quiz_params
      params.fetch(:quiz, {})
    end
end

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
        :text,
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
      client = OpenAI::Client.new

      prompt = <<~PROMPT
        Create 3 trivia questions. Each question should be a JSON object with the following format:
        {
          "text": "What is the capital of France?",
          "options": ["Paris", "London", "Berlin", "Madrid"],
          "correct_option": "Paris"
        }
        Return all 3 questions as a **single valid JSON array**.
        Do not include any additional text or formatting outside of the JSON array.
        Ensure that the options are diverse, and the correct_option is always one of the options.
      PROMPT

      response = client.chat(
        parameters: {
          model: "gpt-3.5-turbo", # using an older model for speed primarily
          messages: [
            { role: "system", content: "You are a trivia question generator." },
            { role: "user", content: prompt }
          ],
          temperature: 0.7
        }
      )

      raw_questions = response.dig("choices", 0, "message", "content")
      unless raw_questions
        Rails.logger.error("OpenAI API Response: Missing 'choices[0].message.content': #{response.inspect}")
        return fallback_questions
      end

      begin
        parsed_questions = JSON.parse(raw_questions)
        unless parsed_questions.is_a?(Array) && parsed_questions.all? { |q| q.is_a?(Hash) }
          raise StandardError, "Invalid structure: Expected an array of hashes, but got #{parsed_questions.inspect}"
        end

        parsed_questions.map do |question|
          {
            text: question["text"],
            options: question["options"],
            correct_option: question["correct_option"]
          }
        end

      rescue JSON::ParserError => e
        Rails.logger.error("JSON Parsing Error: #{e.message}")
        fallback_questions
      rescue StandardError => e
        Rails.logger.error("OpenAI API Error: #{e.message}")
        fallback_questions
      end
    end

    def set_quiz
      @quiz = Quiz.find(params[:id])
      redirect_to quiz_index_url, alert: "Quiz not found." unless @quiz
    end

    def fallback_questions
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
end

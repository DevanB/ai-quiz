require "test_helper"

class QuestionsControllerTest < ActionDispatch::IntegrationTest
  test "should show question" do
    @quiz = quizzes(:one)
    @question = questions(:one)

    get quiz_question_url(@quiz, @question)
    assert_response :success
  end
end

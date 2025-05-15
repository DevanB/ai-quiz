require "test_helper"

class QuizControllerTest < ActionDispatch::IntegrationTest
  setup do
    @quiz = quiz(:one)
  end

  test "should get index" do
    get quiz_url
    assert_response :success
  end

  test "should create quiz" do
    assert_difference("Quiz.count") do
      post quiz_url, params: { quiz: {} }
    end

    assert_redirected_to quiz_url(Quiz.last)
  end

  test "should show quiz" do
    get quiz_url(@quiz)
    assert_response :success
  end
end

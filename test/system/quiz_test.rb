require "application_system_test_case"

class QuizTest < ApplicationSystemTestCase
  setup do
    @quiz = quiz(:one)
  end

  test "visiting the index" do
    visit quiz_url
    assert_selector "h1", text: "Quiz"
  end

  test "should create quiz" do
    visit quiz_url
    click_on "New quiz"

    click_on "Create Quiz"

    assert_text "Quiz was successfully created"
    click_on "Back"
  end
end

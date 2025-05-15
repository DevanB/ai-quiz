require "application_system_test_case"

class ResponsesTest < ApplicationSystemTestCase
  setup do
    @response = responses(:one)
  end

  test "should create response" do
    visit responses_url
    click_on "New response"

    click_on "Create Response"

    assert_text "Response was successfully created"
    click_on "Back"
  end
end

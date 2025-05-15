require "test_helper"

class ResponsesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @response = responses(:one)
  end

  test "should create response" do
    assert_difference("Response.count") do
      post responses_url, params: { response: {} }
    end

    assert_redirected_to response_url(Response.last)
  end
end

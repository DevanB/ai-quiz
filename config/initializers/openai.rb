require "openai"

OpenAI.configure do |config|
  config.access_token = ENV["OPENAI_API_KEY"]
  config.log_errors = true # TODO: turn this off in production
end

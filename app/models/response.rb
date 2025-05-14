class Response < ApplicationRecord
  belongs_to :quiz
  belongs_to :question

  validates :selected_option, presence: true

  before_save :grade_response

  private

  def grade_response
    self.correct = question.correct?(selected_option)
  end
end

class Question < ApplicationRecord
  belongs_to :quiz
  has_many :responses, dependent: :destroy

  validates :content, presence: true
  validates :options, presence: true
  validates :correct_option, presence: true
  validates :position, presence: true, numericality: { only_integer: true }, uniqueness: { scope: :quiz_id }

  before_validation :set_position, on: :create

  def correct?(selected_option)
    selected_option == correct_option
  end

  private

  def set_position
    self.position = (quiz.questions.maximum(:position) || 0) +1
  end
end

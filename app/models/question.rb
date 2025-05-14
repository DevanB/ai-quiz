class Question < ApplicationRecord
  belongs_to :quiz
  has_many :responses, dependent: :destroy

  validates :content, presence: true
  validates :options, presence: true
  validates :correct_option, presence: true

  def correct?(selected_option)
    selected_option == correct_option
  end
end

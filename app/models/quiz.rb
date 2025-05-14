class Quiz < ApplicationRecord
  has_many :questions, dependent: :destroy
  has_many :responses, dependent: :destroy

  validates :status, inclusion: { in: %w[active completed], message: "%{value} is not a valid status" }

  scope :active, -> { where(status: "active") }
  scope :completed, -> { where(status: "completed") }

  def score
    responses.where(correct: true).count
  end
end

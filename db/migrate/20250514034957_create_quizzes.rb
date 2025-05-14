class CreateQuizzes < ActiveRecord::Migration[8.0]
  def change
    create_table :quizzes do |t|
      t.string :status, default: 'active'
      t.timestamps
    end
  end
end

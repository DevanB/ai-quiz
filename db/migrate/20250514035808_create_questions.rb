class CreateQuestions < ActiveRecord::Migration[8.0]
  def change
    create_table :questions do |t|
      t.references :quiz, null: false, foreign_key: true
      t.text :content, null: false
      t.json :options, null: false
      t.string :correct_option, null: false
      t.timestamps
    end
  end
end

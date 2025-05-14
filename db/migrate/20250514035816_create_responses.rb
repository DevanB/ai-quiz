class CreateResponses < ActiveRecord::Migration[8.0]
  def change
    create_table :responses do |t|
      t.references :quiz, null: false, foreign_key: true
      t.references :question, null: false, foreign_key: true
      t.string :selected_option, null: false
      t.boolean :correct, default: false, null: false
      t.timestamps
    end
  end
end

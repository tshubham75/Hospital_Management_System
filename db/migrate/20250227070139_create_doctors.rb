class CreateDoctors < ActiveRecord::Migration[8.0]
  def change
    create_table :doctors do |t|
      t.string :first_name, null: false
      t.string :middle_name
      t.string :last_name, null: false
      t.text :photo, null: false
      t.date :dob
      t.integer :contect_number
      t.text :email, null: false
      t.string :nationality, null: false
      t.string :gender, null: false
      t.string :qualifications, null: false
      t.string :experience, null: false

      t.references :departments, null: false, foreign_key: true
      t.references :users, null:false, foreign_key: true

      t.timestamps
    end
  end
end

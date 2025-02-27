class CreateDepartments < ActiveRecord::Migration[8.0]
  def change
    create_table :departments do |t|
      t.string :name, null: false
      t.timestamps
    end
     execute 'ALTER TABLE departments ADD CONSTRAINT unique_name UNIQUE (name);'
  end
end
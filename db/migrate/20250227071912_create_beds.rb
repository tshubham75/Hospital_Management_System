class CreateBeds < ActiveRecord::Migration[8.0]
  def change
    create_table :beds do |t|
      t.boolean :status, default: true
      t.references :rooms, null: false, foreign_key: true
      t.timestamps
    end
  end
end

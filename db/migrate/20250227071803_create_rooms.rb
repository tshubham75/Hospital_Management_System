class CreateRooms < ActiveRecord::Migration[8.0]
  def change
    create_table :rooms do |t|
      t.string :room_number
      t.string :room_type
      t.boolean :status

      t.timestamps
    end
  end
end

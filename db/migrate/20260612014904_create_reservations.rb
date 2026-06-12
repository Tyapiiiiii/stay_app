class CreateReservations < ActiveRecord::Migration[7.2]
  def change
    create_table :reservations do |t|
      t.references :user, null: false, foreign_key: true
      t.references :room, null: false, foreign_key: true
      t.date :checkin_date
      t.date :checkout_date
      t.integer :total_price
      t.integer :number_of_people

      t.timestamps
    end
  end
end

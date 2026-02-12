class CreateStrolls < ActiveRecord::Migration[8.0]
  def change
    create_table :strolls do |t|
      t.datetime :day
      t.integer :time

      t.timestamps
    end
  end
end

class CreateComandas < ActiveRecord::Migration[8.1]
  def change
    create_table :comandas do |t|
      t.integer :numero

      t.timestamps
    end
  end
end

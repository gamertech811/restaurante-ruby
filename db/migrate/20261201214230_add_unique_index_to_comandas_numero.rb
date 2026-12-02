class AddUniqueIndexToComandasNumero < ActiveRecord::Migration[8.1]
  def change
    add_index :comandas, :numero, unique: true
  end
end
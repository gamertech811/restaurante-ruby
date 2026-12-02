class AddComandaToPedidos < ActiveRecord::Migration[8.1]
  def change
    unless column_exists?(:pedidos, :comanda_id)
      add_reference :pedidos, :comanda, foreign_key: true
    end
  end
end
class Pedido < ApplicationRecord
  validates :mesa, :comanda, :id_prato, presence: true
  belongs_to :comanda
  belongs_to :prato, foreign_key: :id_prato
end
  
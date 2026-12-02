class Pagamento < ApplicationRecord
  validates :valor, :n_comanda, :tipo, :data, presence: true
  belongs_to :comanda,
    foreign_key: :n_comanda,
    primary_key: :numero
end
class Comanda < ApplicationRecord
  has_many :pedidos, dependent: :destroy
  validates :numero, presence: true, uniqueness: true
end
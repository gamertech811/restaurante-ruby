class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable

  enum :role, {
    cliente: "cliente",
    garcom: "garcom",
    financeiro: "financeiro",
    admin: "admin"
  }
end
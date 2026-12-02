# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_02_021716) do
  create_table "comandas", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.integer "numero", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["numero"], name: "index_comandas_on_numero", unique: true
    t.index ["numero"], name: "numero", unique: true
  end

  create_table "dezporcento", id: :integer, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.decimal "valor", precision: 10, scale: 2, null: false
    t.date "data", null: false
  end

  create_table "pagamentos", id: :integer, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.integer "n_comanda", null: false
    t.decimal "valor", precision: 10, scale: 2, null: false
    t.string "tipo", limit: 100, null: false
    t.boolean "dezporcento", default: true, null: false
    t.date "data", null: false
  end

  create_table "pedidos", primary_key: "numero", id: :integer, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.timestamp "created_at", null: false
    t.integer "mesa", null: false
    t.integer "comanda", null: false
    t.integer "id_prato", null: false
    t.datetime "hora", precision: nil
    t.boolean "fechado", default: false, null: false
    t.bigint "comanda_id", null: false
    t.index ["comanda_id"], name: "index_pedidos_on_comanda_id"
  end

  create_table "pratos", primary_key: "numero", id: :integer, charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "nome", null: false
    t.string "descricao", null: false
    t.decimal "preco", precision: 10, scale: 2, null: false
  end

  create_table "produtos", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "nome"
    t.integer "qntd"
    t.float "preco"
    t.text "descricao"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "role", default: "cliente"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end
end

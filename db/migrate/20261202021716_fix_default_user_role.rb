class FixDefaultUserRole < ActiveRecord::Migration[8.1]
  def up
    execute "UPDATE users SET role = 'cliente' WHERE role = 'user'"
    change_column_default :users, :role, from: "user", to: "cliente"
  end

  def down
    change_column_default :users, :role, from: "cliente", to: "user"
  end
end
class Admin::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :exigir_admin
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    @users = User.order(:email)
  end

  def edit
  end

  def update
    dados = user_params

    if dados[:password].blank?
      dados.delete(:password)
      dados.delete(:password_confirmation)
    end

    if @user.update(dados)
      redirect_to admin_users_path, notice: "Usuário atualizado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user == current_user
      redirect_to admin_users_path, alert: "Você não pode excluir sua própria conta."
    else
      @user.destroy!
      redirect_to admin_users_path, notice: "Usuário excluído!"
    end
  end

  private

  def exigir_admin
    redirect_to root_path, alert: "Acesso negado!" unless current_user&.admin?
  end

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(
      :role,
      :password,
      :password_confirmation
    )
  end
end
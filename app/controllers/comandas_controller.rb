class ComandasController < ApplicationController
  before_action :exigir_garcom
  def index
    @comandas = Comanda.includes(:pedidos).all
  end

  def show
    @comanda = Comanda.includes(:pedidos).find(params[:id])
  end
end
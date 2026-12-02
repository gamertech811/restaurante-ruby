class PagamentosController < ApplicationController
  before_action :set_pagamento, only: %i[show]
  before_action :exigir_financeiro

  def index
  @data = params[:data].presence || Date.current.to_s

  begin
    data_busca = Date.iso8601(@data)
    @pagamentos = Pagamento.where(data: data_busca)
  rescue Date::Error
    @pagamentos = Pagamento.none
    flash.now[:alert] = "Data inválida."
  end

  @total = @pagamentos.sum(:valor)
end

  def show
  end

  def new
  @pagamento = Pagamento.new
  @comandas = Comanda.includes(pedidos: :prato).all
  carregar_comandas
end

  def create
  @pagamento = Pagamento.new(pagamento_params)
  @pagamento.data = Date.current
  

  ActiveRecord::Base.transaction do
    if @pagamento.dezporcento?
      taxa = (@pagamento.valor * 0.10).round(2)

      Dezporcento.create!(
        valor: taxa,
        data: Date.current
      )

      @pagamento.valor += taxa
    end

    @pagamento.save!

    Comanda.find_by!(numero: @pagamento.n_comanda).destroy!
  end

  redirect_to pagamentos_path, notice: "Pagamento criado com sucesso"

rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotFound => e
  carregar_comandas
  flash.now[:alert] = "Erro ao registrar pagamento: #{e.message}"
  render :new, status: :unprocessable_entity
end

def carregar_comandas
  @comandas = Comanda.includes(pedidos: :prato).all
end


  private

  def set_pagamento
    @pagamento = Pagamento.find(params[:id])
  end

  def pagamento_params
    params.require(:pagamento).permit(:valor, :n_comanda, :tipo, :dezporcento, :data)
  end
end
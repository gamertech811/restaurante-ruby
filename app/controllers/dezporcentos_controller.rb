class DezporcentosController < ApplicationController
  before_action :exigir_financeiro
  def index
    @data = params[:data].presence || Date.current.to_s

    @dezporcentos = Dezporcento.where(data: @data)
    @total = @dezporcentos.sum(:valor)
  end
end

class PedidosController < ApplicationController
  before_action :set_pedido, only: %i[show edit update destroy]
  before_action :authenticate_user!
  before_action :exigir_garcom

  def index
    @pedidos = Pedido.all
    @pratos = Prato.all
  end

  def show
  end

  def new
    @pedido = Pedido.new
  end

  


def create
  numero_comanda = pedido_params[:comanda].to_i

  @comanda = Comanda.find_or_create_by!(numero: numero_comanda)

  @pedido = Pedido.new(pedido_params.except(:comanda))

  # Preenche a coluna antiga com o número
  @pedido[:comanda] = numero_comanda

  # Associa o objeto Comanda
  @pedido.comanda = @comanda

  @pedido.hora = Time.current

  if @pedido.save
    redirect_to @pedido, notice: "Pedido criado com sucesso"
  else
    render :new, status: :unprocessable_content
  end
end




  def edit
  end

  def update
    if @pedido.update(pedido_params)
      redirect_to @pedido, notice: "Pedido atualizado com sucesso"
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    if @pedido.destroy
      redirect_to pratos_path, notice: "Pedido excluído"
    else
      redirect_to @pedido, alert: "Não foi possível excluir o pedido"
    end
  end

  private

  def set_pedido
    @pedido = Pedido.find(params[:id])
  end

  def pedido_params
    params.require(:pedido).permit(:mesa, :comanda, :id_prato)
  end
end

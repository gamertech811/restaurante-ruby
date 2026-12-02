class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes


  def after_sign_in_path_for(resource)
  case resource.role
  when "cliente"
    pratos_path
  when "garcom"
    pedidos_path
  when "financeiro"
    pagamentos_path
  when "admin"
    produtos_path
  else
    root_path
  end
end
  private

def exigir_admin
  redirect_to root_path, alert: "Acesso negado!" unless current_user&.admin?
end

def exigir_garcom
  unless current_user&.garcom? || current_user&.admin?
    redirect_to root_path, alert: "Acesso negado!"
  end
end

def exigir_financeiro
  unless current_user&.financeiro? || current_user&.admin?
    redirect_to root_path, alert: "Acesso negado!"
  end
end
end

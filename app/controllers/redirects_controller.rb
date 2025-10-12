class RedirectsController < ApplicationController
  def show
    link = Link.find_by(code: params[:code])
    return render_not_found unless link

    link.increment!(:visits)
    # allow_other_host: true permite redirecionar para domínios externos (usar com cuidado)
    redirect_to link.original_url, allow_other_host: true
  end

  private

  def render_not_found
    render file: Rails.public_path.join("404.html"), status: :not_found, layout: false
  end
end

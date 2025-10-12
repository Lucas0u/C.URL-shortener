class LinksController < ApplicationController
  before_action :require_authentication
  before_action :set_link, only: %i[edit update destroy]

  def index
    @link = Current.session.user.links.build
    @links = Current.session.user.links.order(created_at: :desc)
  end

  def new
    @link = Current.session.user.links.build
  end

  def create
    @link = Current.session.user.links.build(link_params)
    if @link.save
      redirect_to links_path, notice: "Link criado com sucesso"
    else
      @links = Current.session.user.links.order(created_at: :desc)
      render :index
    end
  end

  def edit; end

  def update
    if @link.update(link_params)
      redirect_to links_path, notice: "Atualizado"
    else
      render :edit
    end
  end

  def destroy
    @link.destroy
    redirect_to links_path, notice: "Removido"
  end

  private

  def set_link
    @link = Current.session.user.links.find(params[:id])
  end

  def link_params
    params.require(:link).permit(:original_url, :code)
  end
end

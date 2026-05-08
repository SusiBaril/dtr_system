class Admin::InternsController < ApplicationController
  def index
    @interns = User.where(role: :intern).includes(:attendances).order(:created_at).page(params[:intern_page]).per(10)
  end
end

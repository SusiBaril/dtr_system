class SettingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_setting

  def edit
  end

  def update
    if @setting.update(setting_params)
      redirect_to root_path, notice: "Target hours updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_setting
    @setting = Setting.first_or_create(target_hours: 400)
  end

  def setting_params
    params.require(:setting).permit(:target_hours)
  end
end

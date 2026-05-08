class Admin::DashboardController < Admin::BaseController
  def index
    @attendances = Attendance.includes(:user).where(date: Date.today).order(time_in: :desc).page(params[:attendance_page]).per(5)
    @total_interns = User.where(role: :intern).count
    @active_interns = @attendances.where(time_out: nil).count
    @offline_interns = @total_interns - @active_interns


    @recent_logs = Attendance.includes(:user).where(date: Date.today).order(time_in: :desc).page(params[:page]).per(5)

    @top_hours = User.where(role: :intern)
                     .joins(:attendances)
                     .group("users.id")
                     .select("users.*, SUM(attendances.rendered_hours) as total_hours")
                     .order("total_hours DESC")
                     .page(params[:top_page]).per(5)
  end

  private

  def require_admin!
    unless current_user.admin?
      redirect_to root_path, alert: "Access denied."
    end
  end
end

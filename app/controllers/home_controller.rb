class HomeController < ApplicationController
  before_action :authenticate_user!

  def index
    @last_attendance = current_user.attendances.where(date: Date.current, time_out: nil).last
    @timed_in = @last_attendance.present?
    @start_time_ms = @last_attendance&.time_in&.to_i * 1000 if @timed_in
    @attendances = current_user.attendances.order(created_at: :desc).limit(5)
    @remaining_hours = current_user.target_hour.to_f - current_user.attendances.where(date: Date.current.beginning_of_month..Date.current.end_of_month).sum(:rendered_hours).to_f
    if @timed_in
      elapsed_hours = (Time.current - @last_attendance.time_in) / 3600.0
      @remaining_hours -= elapsed_hours
    end
  end

  def time_in
    @attendance = current_user.attendances.new(
      date: Date.current,
      time_in: Time.current
    )
    @attendance.save!
    redirect_to root_path
  end

  def time_out
    attendance = current_user.attendances.find_by(date: Date.current, time_out: nil)

    return redirect_to root_path unless attendance

    time_out_now = Time.current.in_time_zone("Asia/Manila")
    time_in = attendance.time_in.in_time_zone("Asia/Manila")

    elapsed_seconds = (time_out_now - time_in).to_i
    rendered_hours = elapsed_seconds / 3600.0

    ActiveRecord::Base.transaction do
      attendance.update!(
        time_out: time_out_now,
        rendered_hours: rendered_hours
      )

      current_user.tasks.create!(
        attendance: attendance,
        title: "Daily Journal - #{attendance.date}",
        description: "Write your daily tasks and reflection for #{attendance.date}"
      )
    end

    redirect_to root_path
  end
end

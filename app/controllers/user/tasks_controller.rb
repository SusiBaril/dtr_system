class User::TasksController < ApplicationController
  before_action :authenticate_user!

  def index
    @tasks = current_user.tasks.includes(:attendance).order(created_at: :desc)
  end

  def show
    @task = current_user.tasks.find(params[:id])
  end

  def new
    @task = current_user.tasks.new
  end

  def create
    attendance = current_user.attendances.find_by(date: Date.current)

    unless attendance
      redirect_to user_tasks_path, alert: "No attendance found for today"
      return
    end

    @task = current_user.tasks.new(task_params)
    @task.attendance = attendance

    if @task.save
      redirect_to user_task_path(@task)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @task = current_user.tasks.find(params[:id])
  end

  def update
    @task = current_user.tasks.find(params[:id])

    if @task.update(task_params)
      redirect_to user_task_path(@task)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task = current_user.tasks.find(params[:id])
    @task.destroy

    redirect_to user_tasks_path, notice: "Task deleted successfully"
  end

  private

  def task_params
    params.require(:task).permit(:title, :description)
  end
end

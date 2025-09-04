class TasksController < ApplicationController
  before_action :require_user_logged_in!

  def create
    @project = current_user.projects.find(params[:project_id])
    @task = @project.tasks.new(task_params)
    if @task.save
      redirect_to @project, notice: "Task was successfully created."
    else
      redirect_to @project, alert: "Could not create task."
    end
  end

  private

  def task_params
    params.require(:task).permit(:title)
  end

end

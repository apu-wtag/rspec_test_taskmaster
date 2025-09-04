class ProjectsController < ApplicationController
  before_action :require_user_logged_in!
  before_action :set_project, only: [:show, :edit, :update, :destroy]
  def index
    @projects = current_user.projects
  end

  def show
  end

  def new
    @project = Project.new
  end

  def create
    @project = current_user.projects.build(project_params)
    if @project.save
      redirect_to project_path(@project), notice: "Project was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end
  private
  def set_project
    @project = current_user.projects.find_by(id: params[:id])
    redirect_to root_path, alert: "Project Not Found" if @project.nil?
  end
  def project_params
    params.require(:project).permit(:title, :description)
  end
end

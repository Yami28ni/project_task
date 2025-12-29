class ProjectsController < ApplicationController
  before_action :set_project, only: %i[show archive]
  def index
    @projects=Project.all
    #@project=Project.active
  end

  def show
    @project=Project.find(params[:id])
  end

  def new
    @project=Project.new
  end

  def create
    @project=current_user.projects.build(project_params)
    if @project.save
      redirect_to @project,notice: "Project created"
    else
      render :new,status: :unprocessable_entity
    end
  end

  def archive
    @product.update(archived: true)
    redirect_to projects_path
  end

  private

  def project_params
    params.require(:project).permit(:title,:start_date,:end_date,:archived)
  end

  def set_project
    @project=Project.find(params[:id])
  end
end


class ProjectTasksController < ApplicationController
  before_action :set_task, only: %i[show]
  before_action :set_project, only: %i[new create]
  def index
    @tasks = ProjectTask.includes(:users, :project)
    @users = User.all
  end

  
  def show
  end

  
  def new
    # @project = Project.find(params[:project_id])
    @task = @project.project_tasks.build
    @users = User.all
  end

  
  def update
    @task = ProjectTask.find(params[:id])
    # binding.pry
    if TaskAssignment.create(user_id: task_params_update["user_id"], project_task_id: @task.id)
      redirect_to project_project_tasks_path(@task.project), notice: "Users assigned successfully"
    else
      redirect_to project_project_tasks_path(@task.project), alert: "Failed to assign users"
    end
  end

  def create
    
    @task=@project.project_tasks.build(task_params)
    # @task.user_id = 3
    if @task.save
      TaskAssignment.create(
      user_id: params[:project_task][:user_id],
      project_task_id: @task.id
    )

    
      TaskMailer.task_assigned(@task, params[:project_task][:user_id]).deliver_now

      redirect_to project_project_tasks_path(@project), notice:"Task created successfully"
    else
      @users=User.all
      render :new
    end
  end

  private

  # def set_task
  #   binding.pry
  #   @tasks=ProjectTask.find(params[:id])
  # end

  def set_project
    @project = Project.find(params[:project_id])
  end

  def task_params
    params.require(:project_task).permit(:title,:status,image: [])
  end

  def task_params_update
    params.require(:project_task).permit(:user_id)
  end
end




class CommentsController < ApplicationController
  def create
    task=ProjectTask.find(params[:project_task_id])
    task.comments.create!(body: params[:comment][:body],user: current_user)
    redirect_to task
  end

  def destroy
    Comment.find(params[:id]).destroy
    redirect_back fallback_location: root_path
  end
end

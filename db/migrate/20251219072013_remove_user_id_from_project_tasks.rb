class RemoveUserIdFromProjectTasks < ActiveRecord::Migration[8.1]
  def change
    remove_column :project_tasks, :user_id, :integer
  end
end

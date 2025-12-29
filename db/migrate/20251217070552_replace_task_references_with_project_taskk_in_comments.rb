class ReplaceTaskReferencesWithProjectTaskkInComments < ActiveRecord::Migration[8.1]
  def change
    remove_reference :comments, :task, foreign_key: true
    add_reference :comments, :project_task, null: false, foreign_key: true
  end
end

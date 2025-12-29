class CreateProjectTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :project_tasks do |t|
      t.string :title
      t.integer :status
      t.references :project, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

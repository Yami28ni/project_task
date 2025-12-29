class RenameAchivedToArchivedInProjects < ActiveRecord::Migration[8.1]
  def change
    rename_column :projects, :achived, :archived
  end
end

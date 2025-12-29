class ProjectTask < ApplicationRecord
  has_many_attached :image do |attachable|
      attachable.variant :thumb, resize_to_limit: [200,200]
  end
  
  has_rich_text :description
  belongs_to :project
  has_many :task_assignments, dependent: :destroy
  has_many :users, through: :task_assignments
  has_many :comments, dependent: :destroy

  validates :title,presence: true

  enum :status,{ todo: 0,in_progress: 1,done: 2}
end

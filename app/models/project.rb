class Project < ApplicationRecord
  belongs_to :user
  has_many :project_tasks, dependent: :destroy
  
  validates :title,presence: true
  scope :active, -> { where(archived: false) }
end

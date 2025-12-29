class User < ApplicationRecord
     #callback
    #before_create :set_default_role

    has_many :projects, dependent: :destroy
    has_many :task_assignments,dependent: :destroy
    has_many :project_tasks, through: :task_assignments
    has_many :comments, dependent: :destroy

    enum :role,{ member: 0 ,admin: 1}
    #validation
    validates :name, presence: true
    validates :email, presence: true, uniqueness: true
    
    #callback
    # before_create :set_default_role

    # private

    # def set_default_role
    #     self.role ||= "member"
    # end
end

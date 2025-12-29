class TaskMailer < ApplicationMailer
    def task_assigned(task,user_id)
        @task=task
        @user=User.find(user_id)
        @project=task.project

        mail(
            to: @user.email,
            subject: "New Task Assigned: #{@task.title}"
        )
    end
end

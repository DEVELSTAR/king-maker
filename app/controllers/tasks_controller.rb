class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_goal
  before_action :set_task, only: [ :show, :update, :destroy ]

  def show
    @sub_tasks = @task.sub_tasks
    @new_sub_task = SubTask.new
  end

  def create
    @task = @goal.tasks.build(task_params)

    # Handle specific days logic if needed, but array column handles array input
    if @task.save
      redirect_to @goal, notice: "Task created successfully!"
    else
      redirect_to @goal, alert: "Could not create task: #{@task.errors.full_messages.join(', ')}"
    end
  end

  def update
    if @task.update(task_params)
      redirect_to @goal, notice: "Task updated!"
    else
      redirect_to @goal, alert: "Could not update task."
    end
  end

  def destroy
    @task.destroy
    redirect_to @goal, notice: "Task deleted."
  end

  private

  def set_goal
    @goal = current_user.goals.find(params[:goal_id])
  end

  def set_task
    @task = @goal.tasks.find(params[:id])
  end

  def task_params
    p = params.require(:task).permit(
      :title, :description, :frequency, :is_everyday,
      specific_dates: [], specific_days: [],
      sub_tasks_attributes: [ :id, :title, :is_everyday, :_destroy, specific_dates: [], specific_days: [] ]
    )
    p[:specific_dates].reject!(&:blank?) if p[:specific_dates]
    p
  end
end

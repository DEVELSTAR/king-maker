class SubTasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_parents

  def create
    @sub_task = @task.sub_tasks.build(sub_task_params)

    if @sub_task.save
      redirect_back fallback_location: authenticated_root_path, notice: "Sub-task added"
    else
      redirect_back fallback_location: authenticated_root_path, alert: "Could not add sub-task"
    end
  end

  def update
    @sub_task = @task.sub_tasks.find(params[:id])
    if @sub_task.update(sub_task_params)
      redirect_back fallback_location: authenticated_root_path, notice: "Sub-task updated"
    else
      redirect_back fallback_location: authenticated_root_path, alert: "Could not update sub-task"
    end
  end

  def destroy
    @sub_task = @task.sub_tasks.find(params[:id])
    @sub_task.destroy
    redirect_back fallback_location: authenticated_root_path, notice: "Sub-task removed"
  end

  private

  def set_parents
    @goal = current_user.goals.find(params[:goal_id])
    @task = @goal.tasks.find(params[:task_id])
  end

  def sub_task_params
    p = params.require(:sub_task).permit(:title, :is_completed, :is_everyday, specific_dates: [], specific_days: [])
    p[:specific_dates].reject!(&:blank?) if p[:specific_dates]
    p
  end
end

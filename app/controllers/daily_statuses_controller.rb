class DailyStatusesController < ApplicationController
  before_action :authenticate_user!

  def create
    @goal = current_user.goals.find(params[:daily_status][:goal_id])
    @task = @goal.tasks.find(params[:daily_status][:task_id])
    @date = params[:daily_status][:date] || Date.current

    @daily_status = @goal.daily_statuses.find_or_initialize_by(
      task: @task,
      date: @date
    )

    @daily_status.status = params[:daily_status][:status]

    if @daily_status.save
      redirect_back(fallback_location: authenticated_root_path, notice: "Task updated!")
    else
      redirect_back(fallback_location: authenticated_root_path, alert: "Could not update task.")
    end
  end

  def update
    # Reuse create logic for simplicity as we find_or_initialize
    create
  end
end

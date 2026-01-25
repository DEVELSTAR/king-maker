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
      respond_to do |format|
        format.html { redirect_back(fallback_location: authenticated_root_path, notice: "Task updated!") }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html { redirect_back(fallback_location: authenticated_root_path, alert: "Could not update task.") }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("flash-messages", partial: "shared/flash") }
      end
    end
  end

  def update
    # Reuse create logic for simplicity as we find_or_initialize
    create
  end
end

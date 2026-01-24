class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @goal = current_user.active_goal
    
    if @goal
      @today = Date.current
      @tasks = @goal.tasks.where(is_everyday: true).or(@goal.tasks.where("? = ANY(specific_days)", @today.wday))
      @not_to_dos = @goal.not_to_dos.where(is_everyday: true)
      @daily_statuses = @goal.daily_statuses.for_date(@today)
      @notes = @goal.notes.for_date(@today)
      @streak = @goal.streaks.find_or_create_by(user: current_user)
    else
      redirect_to new_goal_path, alert: "Please create a goal first to get started!"
    end
  end

  def progress
    @goal = current_user.active_goal
    
    if @goal
      @streak = @goal.streaks.find_or_create_by(user: current_user)
      @daily_statuses = @goal.daily_statuses.order(date: :desc).limit(30)
      @completion_stats = calculate_completion_stats
    else
      redirect_to new_goal_path, alert: "Please create a goal first!"
    end
  end

  private

  def calculate_completion_stats
    total_days = (@goal.start_date..Date.current).count
    completed_days = @goal.daily_statuses.where(status: 'completed').count
    partial_days = @goal.daily_statuses.where(status: 'partial').count
    missed_days = @goal.daily_statuses.where(status: 'missed').count
    
    {
      total: total_days,
      completed: completed_days,
      partial: partial_days,
      missed: missed_days,
      completion_rate: total_days > 0 ? (completed_days.to_f / total_days * 100).round(1) : 0
    }
  end
end


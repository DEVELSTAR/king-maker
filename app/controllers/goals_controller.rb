class GoalsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_goal, only: [ :show, :edit, :update, :destroy, :activate ]

  def index
    @goals = current_user.goals.order(created_at: :desc)
  end

  def show
    @tasks = @goal.tasks
    @not_to_dos = @goal.not_to_dos
  end

  def new
    @goal = current_user.goals.build(start_date: Time.zone.today, end_date: Time.zone.today + 30.days)
  end

  def create
    @goal = current_user.goals.build(goal_params)

    if @goal.save
      # If this is the first goal or user wants it active, make it active
      if current_user.goals.count == 1
        @goal.update(is_active: true)
      end

      redirect_to @goal, notice: "Goal was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @goal.update(goal_params)
      redirect_to @goal, notice: "Goal was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @goal.destroy
    redirect_to goals_url, notice: "Goal was successfully deleted."
  end

  def activate
    # Deactivate all other goals
    current_user.goals.update_all(is_active: false)
    # Activate this goal
    @goal.update(is_active: true)

    redirect_to authenticated_root_path, notice: "#{@goal.title} is now your active goal!"
  end

  private

  def set_goal
    @goal = current_user.goals.find(params[:id])
  end

  def goal_params
    params.require(:goal).permit(:title, :motivation, :start_date, :end_date, :icon, :color, :is_active)
  end
end

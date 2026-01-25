class NotToDosController < ApplicationController
  before_action :authenticate_user!
  before_action :set_goal

  def index
    @not_to_dos = @goal.not_to_dos
  end

  def new
    @not_to_do = @goal.not_to_dos.build(is_everyday: true)
  end

  def create
    @not_to_do = @goal.not_to_dos.build(not_to_do_params)

    if @not_to_do.save
      redirect_to @goal, notice: "Not-to-do item added."
    else
      redirect_to @goal, alert: "Could not add item: #{@not_to_do.errors.full_messages.join(', ')}"
    end
  end

  def destroy
    @not_to_do = @goal.not_to_dos.find(params[:id])
    @not_to_do.destroy
    redirect_to @goal, notice: "Item removed."
  end

  private

  def set_goal
    @goal = current_user.goals.find(params[:goal_id])
  end

  def not_to_do_params
    p = params.require(:not_to_do).permit(:title, :description, :is_everyday, specific_dates: [], specific_days: [])
    p[:specific_dates].reject!(&:blank?) if p[:specific_dates]
    p
  end
end

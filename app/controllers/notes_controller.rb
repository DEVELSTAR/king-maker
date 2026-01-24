class NotesController < ApplicationController
  before_action :authenticate_user!

  def create
    @goal = current_user.goals.find(params[:note][:goal_id])
    @date = params[:note][:date] || Date.current

    @note = @goal.notes.find_or_initialize_by(date: @date)
    @note.user = current_user
    @note.content = params[:note][:content]

    if @note.save
      redirect_back(fallback_location: authenticated_root_path, notice: "Note saved successfully.")
    else
      redirect_back(fallback_location: authenticated_root_path, alert: "Could not save note.")
    end
  end
end

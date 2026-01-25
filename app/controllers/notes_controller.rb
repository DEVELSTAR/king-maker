class NotesController < ApplicationController
  before_action :authenticate_user!

  def index
    @notes = current_user.notes.includes(:goal).order(date: :desc)
  end

  def create
    @goal = current_user.goals.find(params[:note][:goal_id])
    @date = params[:note][:date] || Date.current

    @note = @goal.notes.find_or_initialize_by(date: @date)
    @note.user = current_user
    @note.content = params[:note][:content]

    if @note.save
      respond_to do |format|
        format.html { redirect_back(fallback_location: authenticated_root_path, notice: "Reflection saved.") }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html { redirect_back(fallback_location: authenticated_root_path, alert: "Could not save.") }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("flash-messages", partial: "shared/flash") }
      end
    end
  end

  def destroy
    @note = current_user.notes.find(params[:id])
    @note.destroy
    redirect_to notes_path, notice: "Reflection deleted."
  end
end

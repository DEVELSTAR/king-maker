class Streak < ApplicationRecord
  belongs_to :user
  belongs_to :goal

  after_initialize :set_defaults, if: :new_record?

  private

  def set_defaults
    self.current_streak ||= 0
    self.longest_streak ||= 0
  end
end

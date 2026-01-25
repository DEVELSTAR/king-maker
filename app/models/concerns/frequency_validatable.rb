module FrequencyValidatable
  extend ActiveSupport::Concern

  included do
    validate :must_have_frequency
    validate :dates_within_timeline
  end

  private

  def must_have_frequency
    if !is_everyday && specific_days.blank? && specific_dates.blank?
      errors.add(:base, "Please select 'Every Day', specific days of the week, or specific dates.")
    end
  end

  def dates_within_timeline
    return if specific_dates.blank?

    parent_goal = respond_to?(:goal) ? goal : task&.goal
    return unless parent_goal

    specific_dates.each do |date|
      if date < parent_goal.start_date || date > parent_goal.end_date
        errors.add(:base, "Date #{date} is outside the goal's timeline (#{parent_goal.start_date} - #{parent_goal.end_date})")
      end
    end
  end
end

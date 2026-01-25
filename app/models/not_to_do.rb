class NotToDo < ApplicationRecord
  belongs_to :goal

  validates :title, presence: true
  include FrequencyValidatable

  scope :for_date, ->(date) {
    where(is_everyday: true)
      .or(where("? = ANY(specific_days)", date.wday))
      .or(where("? = ANY(specific_dates)", date))
  }
end

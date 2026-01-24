class DailyStatus < ApplicationRecord
  belongs_to :goal
  belongs_to :task

  validates :status, presence: true, inclusion: { in: %w[completed partial missed] }
  validates :date, presence: true

  scope :for_date, ->(date) { where(date: date) }
end

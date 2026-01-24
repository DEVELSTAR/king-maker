class Note < ApplicationRecord
  belongs_to :user
  belongs_to :goal

  validates :content, presence: true
  validates :date, presence: true

  scope :for_date, ->(date) { where(date: date) }
  scope :recent, -> { order(date: :desc).limit(10) }
end

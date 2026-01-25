class Task < ApplicationRecord
  belongs_to :goal

  has_many :sub_tasks, dependent: :destroy
  accepts_nested_attributes_for :sub_tasks, allow_destroy: true, reject_if: :all_blank
  has_many :daily_statuses, dependent: :destroy

  validates :title, presence: true
  include FrequencyValidatable

  validates :title, presence: true
end

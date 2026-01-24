class Task < ApplicationRecord
  belongs_to :goal
  
  has_many :sub_tasks, dependent: :destroy
  has_many :daily_statuses, dependent: :destroy

  validates :title, presence: true
end

class NotToDo < ApplicationRecord
  belongs_to :goal

  validates :title, presence: true
  include FrequencyValidatable

  validates :title, presence: true
end

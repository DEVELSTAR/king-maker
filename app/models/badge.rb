class Badge < ApplicationRecord
  belongs_to :user
  belongs_to :goal

  validates :name, presence: true
end

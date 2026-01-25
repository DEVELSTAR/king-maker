class Goal < ApplicationRecord
  belongs_to :user

  has_many :tasks, dependent: :destroy
  has_many :not_to_dos, dependent: :destroy
  has_many :daily_statuses, dependent: :destroy
  has_many :notes, dependent: :destroy
  has_many :badges, dependent: :destroy
  has_many :streaks, dependent: :destroy

  validates :title, :motivation, presence: true
  validates :start_date, :end_date, presence: true
  validate :end_date_after_start_date

  scope :active, -> { where(is_active: true).where("end_date >= ?", Date.current) }

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date < start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
end

class Task < ApplicationRecord
  belongs_to :goal
  belongs_to :parent, class_name: "Task", optional: true
  has_many :sub_tasks, class_name: "Task", foreign_key: "parent_id", dependent: :destroy
  accepts_nested_attributes_for :sub_tasks, allow_destroy: true, reject_if: :all_blank

  has_many :daily_statuses, dependent: :destroy

  validates :title, presence: true
  include FrequencyValidatable

  scope :root, -> { where(parent_id: nil) }
  scope :nested, -> { where.not(parent_id: nil) }

  scope :for_date, ->(date) {
    where(is_everyday: true)
      .or(where("? = ANY(specific_days)", date.wday))
      .or(where("? = ANY(specific_dates)", date))
  }

  before_validation :inherit_goal_from_parent

  private

  def inherit_goal_from_parent
    self.goal_id ||= parent.goal_id if parent.present?
  end
end

class User < ApplicationRecord
  self.table_name = "app_users"
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :goals, dependent: :destroy
  has_many :notes, dependent: :destroy
  has_many :badges, dependent: :destroy
  has_many :streaks, dependent: :destroy

  # Validations
  validates :name, presence: true

  # Helper method to get active goals
  def active_goals
    goals.where(is_active: true)
  end
end

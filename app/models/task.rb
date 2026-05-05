class Task < ApplicationRecord
  belongs_to :attendance
  belongs_to :user

  validates :title, presence: true
  validate :attendance_belongs_to_user

  private

  def attendance_belongs_to_user
    if attendance && attendance.user_id != user_id
      errors.add(:attendance, "must belong to the same user")
    end
  end
end

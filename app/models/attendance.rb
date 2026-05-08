class Attendance < ApplicationRecord
  extend FriendlyId
  friendly_id :slug_label, use: :slugged

  belongs_to :user
  has_many :tasks, dependent: :destroy, inverse_of: :attendance

  def slug_label
    return "dtr-unknown" if time_in.blank?
    "#{time_in.strftime('dtr-%Y-%m-%d')}-#{SecureRandom.hex(3)}"
  end

  def status
    time_out.nill? ? "Active" : "Offline"
  end
end

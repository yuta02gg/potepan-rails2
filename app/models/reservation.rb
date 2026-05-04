class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :check_in, presence: true
  validates :check_out, presence: true
  validates :people, presence: true, numericality: { greater_than_or_equal_to: 1 }

  validate :check_in_after_today
  validate :check_out_after_check_in

  def check_in_after_today
    return if check_in.blank?

    if check_in < Date.current
      errors.add(:check_in, "は本日以降にしてください")
    end
  end

  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?

    if check_out <= check_in
      errors.add(:check_out, "はチェックイン日より後にしてください")
    end
  end
end

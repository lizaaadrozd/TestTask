class CheckInAssignment < ApplicationRecord
  belongs_to :flight_instance
  belongs_to :check_in_counter

  validates :active_from, :active_to, presence: true
  validate :no_time_overlap

  private

  def no_time_overlap
    overlap = CheckInAssignment
      .where(check_in_counter_id: check_in_counter_id)
      .where.not(id: id)
      .where("active_from < ? AND active_to > ?", active_to, active_from)
      .exists?

    errors.add(:check_in_counter_id, "overlaps with another assignment") if overlap
  end
end

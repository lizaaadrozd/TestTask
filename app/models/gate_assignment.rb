class GateAssignment < ApplicationRecord
  belongs_to :flight_instance
  belongs_to :gate

  validates :active_from, :active_to, presence: true
  validate :no_time_overlap_for_gate

  private

  def no_time_overlap_for_gate
    overlap = GateAssignment
      .where(gate_id: gate_id)
      .where.not(id: id)
      .where("active_from < ? AND active_to > ?", active_to, active_from)
      .exists?

    if overlap
      errors.add(:gate_id, "is already assigned for overlapping time range")
    end
  end
end

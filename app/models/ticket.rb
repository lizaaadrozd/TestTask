class Ticket < ApplicationRecord
  belongs_to :booking
  belongs_to :flight_instance
  belongs_to :seat, optional: true

  has_one :boarding_pass, dependent: :destroy

  validate :seat_unique_per_flight_instance

  def checked_in?
    boarding_pass.present?
  end

  private

  def seat_unique_per_flight_instance
    return if seat_id.nil?

    conflict = Ticket
      .where(flight_instance_id: flight_instance_id, seat_id: seat_id)
      .where.not(id: id)
      .exists?

    errors.add(:seat_id, "already taken for this flight instance") if conflict
  end
end

class FlightInstance < ApplicationRecord
  belongs_to :flight

  has_one :gate_assignment, dependent: :destroy
  has_one :check_in_assignment, dependent: :destroy
  has_one :baggage_belt_assignment, dependent: :destroy

  enum status: {
    scheduled: "scheduled",
    boarding: "boarding",
    departed: "departed",
    arrived: "arrived",
    delayed: "delayed",
    cancelled: "cancelled"
  }

  validates :scheduled_departure_at, :scheduled_arrival_at, presence: true

  validate :arrival_after_departure
  validate :actual_times_logic

  private

  def arrival_after_departure
    return if scheduled_departure_at.blank? || scheduled_arrival_at.blank?

    if scheduled_arrival_at <= scheduled_departure_at
      errors.add(:scheduled_arrival_at, "must be after departure")
    end
  end

  def actual_times_logic
    if actual_departure_at && scheduled_departure_at &&
       actual_departure_at < scheduled_departure_at
      errors.add(:actual_departure_at, "cannot be earlier than scheduled departure")
    end

    if actual_arrival_at && scheduled_arrival_at &&
       actual_arrival_at < scheduled_arrival_at
      errors.add(:actual_arrival_at, "cannot be earlier than scheduled arrival")
    end
  end
end

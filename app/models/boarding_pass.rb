class BoardingPass < ApplicationRecord
  belongs_to :ticket

  validates :ticket_id, uniqueness: true
  validate :ticket_must_be_checked_in

  private

  def ticket_must_be_checked_in
    unless ticket&.seat.present?
      errors.add(:ticket, "must have assigned seat (checked in)")
    end
  end
end

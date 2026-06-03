class Seat < ApplicationRecord
  belongs_to :aircraft

  enum cabin_class: {
    economy: 0,
    business: 1,
    first: 2
  }

  validates :seat_number, presence: true
  validates :cabin_class, presence: true

  validates :seat_number, uniqueness: {
    scope: :aircraft_id,
    message: "must be unique per aircraft"
  }
end

class Ticket < ApplicationRecord
  belongs_to :booking
  belongs_to :flight_instance
  belongs_to :seat
end

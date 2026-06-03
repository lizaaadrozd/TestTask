class CheckInAssignment < ApplicationRecord
  belongs_to :flight_instance
  belongs_to :check_in_counter
end

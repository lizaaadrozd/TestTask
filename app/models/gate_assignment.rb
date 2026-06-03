class GateAssignment < ApplicationRecord
  belongs_to :flight_instance
  belongs_to :gate
end

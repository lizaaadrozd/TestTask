class Flight < ApplicationRecord
  belongs_to :airline
  
  belongs_to :origin_airport, class_name: "Airport"
  belongs_to :destination_airport, class_name: "Airport"

  has_many :flight_instances, dependent: :destroy
  has_many :gate_assignments, through: :flight_instances
  has_many :gates, through: :gate_assignments

  validates :number, presence: true, uniqueness: { scope: :airline_id }
end

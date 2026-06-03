class Booking < ApplicationRecord
  belongs_to :passenger

  has_many :tickets, dependent: :destroy
  has_many :flight_instances, through: :tickets
  has_many :baggage, dependent: :destroy

  validates :pnr, presence: true, uniqueness: true
end

class Airline < ApplicationRecord
  has_many :aircrafts
  has_many :seats, through: :aircrafts
  
  validates :name, :code, presence: true
  validates :code, uniqueness: true
end

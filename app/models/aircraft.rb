class Aircraft < ApplicationRecord
  belongs_to :airline
  has_many :seats

  validates :model, :registration_number, presence: true
  validates :registration_number, uniqueness: true
end

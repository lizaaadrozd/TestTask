class Terminal < ApplicationRecord
  belongs_to :airport
  has_many :gates
  has_many :check_in_counters

  validates :name, :code, :airport_id, presence: true
  validates :code, uniqueness: { scope: :airport_id, message: "must be unique within the same airport" }
end

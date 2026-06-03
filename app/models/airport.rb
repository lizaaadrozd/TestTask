class Airport < ApplicationRecord
  has_many :terminals

  validates :name, :code, presence: true
end

class CheckInCounter < ApplicationRecord
  belongs_to :terminal

  validates :name, :code, :terminal_id, presence: true
  validates :code, uniqueness: { scope: :terminal_id, message: "must be unique within the same terminal" }
end

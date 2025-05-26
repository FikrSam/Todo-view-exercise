class Todo < ApplicationRecord
  validates :title, presence: true
  validates :status, inclusion: { in: [ "pending", "done" ], message: "%{value} is not a valid status" }
end

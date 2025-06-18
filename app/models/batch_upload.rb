class BatchUpload < ApplicationRecord
  has_many :images

  enum status: {
    pending: 0,
    processing: 1,
    completed: 2,
    failed: 3
  }

  validates :name, presence: true
end

class Image < ApplicationRecord
  has_one_attached :image
  belongs_to :batch_upload, optional: true

  enum status: {
    pending: 0,
    processing: 1,
    completed: 2,
    failed: 3
  }

  validates :name, presence: true
end

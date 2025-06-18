class ImageVariant < ApplicationRecord
  has_many_attached :images
  belongs_to :image

  enum status: {
    pending: 0,
    processing: 1,
    completed: 2,
    failed: 3
  }

  enum size: {
    thumbnail: 0,
    medium: 1,
    large: 2
  }

  enum format: {
    png: 0,
    jpg: 1,
    webp: 2,
    svg: 3
  }

  validates :size, presence: true
end

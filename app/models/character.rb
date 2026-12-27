class Character < ApplicationRecord
  has_many :users

  validates :name, presence: true
  validates :name, uniqueness: true
  validates :image_path, presence: true
end

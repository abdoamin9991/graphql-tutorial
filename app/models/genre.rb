class Genre < ApplicationRecord
  has_many :movies_genre, dependent: :destroy
  has_many :genres, through: :movies_genre

  validates :name, presence: true, uniqueness: true
end

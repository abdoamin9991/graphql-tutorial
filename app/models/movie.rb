class Movie < ApplicationRecord
  has_many :movie_genres, dependent: :destroy
  has_many :genres, through: :movie_genres

  validates :tconst, uniqueness: true, allow_nil: true

  scope :by_genre, ->(name) {
    joins(:genres).where(genres: { name: name })
  }

  scope :by_year_range, ->(from, to) {
    where(start_year: from..to)
  }
  scope :by_min_rating, ->(rating) {
    where("average_rating >= ?", rating)
  }

  scope :search, ->(query) {
    where("primary_title ILIKE ? OR original_title ILIKE ?", "%#{query}%", "%#{query}%").distinct
  }
end

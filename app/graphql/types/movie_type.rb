module Types
  class MovieType < Types::BaseObject
    field :id, ID, null: false
    field :primary_title, String, null: false
    field :original_title, String
    field :title_type, String
    field :start_year, Integer
    field :end_year, Integer
    field :runtime_minutes, Integer
    field :is_adult, Boolean
    field :average_rating, Float
    field :num_votes, Integer
    field :genres, [Types::GenreType], null: true

  end
end
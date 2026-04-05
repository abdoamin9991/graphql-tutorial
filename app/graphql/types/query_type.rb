# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :movies, [MovieType], null:false do
      argument :query, String, required:false
      argument :genre, String, required:false
      argument :min_rating, Float, required:false
      argument :from_year, Integer, required:false
      argument :to_year, Integer, required:false
      argument :limit, Integer, required:false
    end

    field :movie, MovieType, null:true do
      argument :id, ID, required:true
    end

    field :me, UserType, null:true

    def movies(query: nil, genre: nil, min_rating: nil, from_year: nil, to_year:nil, limit: 20)
      scope = Movie.includes(:genres)
      scope = scope.search(query) if query.present?
      scope = scope.by_genre(genre) if genre.present?
      scope = scope.by_min_rating(min_rating) if min_rating.present?
      scope = scope.by_year_range(from_year, to_year) if from_year.present?
      scope.limit(limit)
    end

    def movie(id:)
      Movie.includes(:genres).find(id)
    end
    def me
      context[:current_user]
    end
  end
end

module Api
  module V1
    class MoviesController < ApplicationController
      before_action :authenticate!
      before_action :set_movie, only: [:update, :destroy]

      def create
        movie = Movie.new(movie_params)
        if movie.save
          attach_genres(movie)
          render json: movie, include: :genres, status: :created
        else
          render json: { errors: movie.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @movie.update(movie_params)
          attach_genres(@movie) if params[:genre_ids].present?
          render json: @movie, include: :genres
        else
          render json: { errors: @movie.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @movie.destroy
        head :no_content
      end

      private

      def movie_params
        params.permit(
          :primary_title, :original_title, :title_type,
          :start_year, :end_year, :runtime_minutes,
          :is_adult
        )
      end

      def set_movie
        @movie = Movie.find(params[:id])
      end

      def attach_genres(movie)
        return unless params[:genre_ids].is_a?(Array)
        movie.movie_genres.destroy_all
        params[:genre_ids].each do |genre_id|
          movie.movie_genres.create(genre_id: genre_id)
        end
      end
    end
  end
end
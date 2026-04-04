class CreateActorsMovies < ActiveRecord::Migration[8.1]
  def change
    create_table :actors_movies, id: false do |t|
      t.belongs_to :actor, null: false, foreign_key: true
      t.belongs_to :movie, null: false, foreign_key: true
    end
  end
end

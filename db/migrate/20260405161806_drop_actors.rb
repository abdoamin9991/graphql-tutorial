class DropActors < ActiveRecord::Migration[8.1]
  def change
    drop_table :actors_movies
    drop_table :actors
  end
end

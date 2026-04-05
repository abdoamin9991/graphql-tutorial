class AddFieldsToMovie < ActiveRecord::Migration[8.1]
  def change
    add_column :movies, :tconst, :string
    add_column :movies, :title_type, :string
    add_column :movies, :primary_title, :string
    add_column :movies, :original_title, :string
    add_column :movies, :is_adult, :boolean
    add_column :movies, :start_year, :integer
    add_column :movies, :end_year, :integer
    add_column :movies, :runtime_minutes, :integer
    add_column :movies, :average_rating, :decimal, precision: 2, scale: 1
    add_column :movies, :num_votes, :integer

    add_index :movies, :tconst, unique: true
  end
end

class RemoteTitleFromMovie < ActiveRecord::Migration[8.1]
  def change
    remove_column :movies, :title
  end
end

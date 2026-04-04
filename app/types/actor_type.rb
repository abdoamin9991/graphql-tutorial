class ActorType < GraphQL::Schema::Object
  field :id, ID
  field :name, String
  field :bio, String
  field :movies, [MovieType], null: false do
    argument :size, Integer, required: false, default_value: 10
  end

  def movies(size:)
    object.movies.limit(size)
  end
end
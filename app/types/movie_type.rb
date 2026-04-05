class MovieType < GraphQL::Schema::Object
  field :id, ID
  field :title, String
  field :summary, String
  field :year, Integer
  field :actors, [ActorType], null: false do
    argument :size, Integer, required: false, default_value: 10
  end

  def actors(size:)
    object.actors.limit(size)
  end
end

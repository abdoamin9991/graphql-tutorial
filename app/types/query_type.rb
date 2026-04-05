class QueryType < GraphQL::Schema::Object
  field :movie, MovieType do
    argument :id, ID, required: true
  end

  field :actor, ActorType do
    argument :id, ID, required: true
  end

  def movie(id:)
    Movie.find(id)
  end

  def actor(id:)
    Actor.find(id)
  end
end
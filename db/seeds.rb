require 'httparty'
TDMB_KEY = ENV.fetch('TDMB_KEY')
BASE_URL = 'https://api.themoviedb.org/3'

puts 'Fetching genres...'
genre_response = HTTParty.get("#{BASE_URL}/genre/movie/list", query: {api_key: TDMB_KEY})
genre_map = {}

genre_response["genres"].each do |g|
  genre = Genre.find_or_create_by!(name: g["name"])
  genre_map[g["id"]] = genre
end

puts "Created #{Genre.count} genres."

puts "Fetching movies..."
(1..10).each do |page|
  response = HTTParty.get("#{BASE_URL}/movie/top_rated", query: {
    api_key: TDMB_KEY,
    page:
  })

  response["results"].each do |m|
    movie = Movie.find_or_create_by!(tconst: "tmdb-#{m["id"]}") do |record|
      record.primary_title = m["title"]
      record.original_title = m["original_title"]
      record.start_year = m["release_date"].split("-").first.to_i
      record.average_rating = m["vote_average"]
      record.num_votes = m["vote_count"]
      record.is_adult = m['adult']
      record.title_type = "movie"
    end
    m["genre_ids"]&.each do |gid|
      genre = genre_map[gid]
      MovieGenre.find_or_create_by!(movie: movie, genre: genre) if genre
    end
  end
  puts "  page #{page} done. (#{Movie.count} movies total)"

  sleep 0.3
end

puts "Done! (#{Movie.count} movies total) #{Genre.count} genres total"
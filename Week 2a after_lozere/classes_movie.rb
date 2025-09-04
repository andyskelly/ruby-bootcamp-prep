class Movie
def initialize(title, director, year, genre)
  @title = title
  @director = director
  @year = year
  @genre = genre
  @rating = 0
  @watched = false
end

  def display_info
    puts "#{@title} (#{@year}) by #{@director}"
    puts "Genre: #{@genre}"
    status = @watched ? "Watched" : "Not watched"
    puts "Status: #{status}, Rating: #{@rating}/5"
  end

def rate_movie(rating)
  if rating >= 1 && rating <= 5
    @rating = rating
    @watched = true
    puts "Rated '#{@title}' as #{@rating}/5"
  else
    puts "Rating must be between 1 and 5"
  end
end

def mark_watched
  @watched = true
  puts "Marked '#{@title}' as watched"
end

def is_highly_rated?
  return @rating >= 4
end
end

movie1 = Movie.new("The Godfather", "Francis Ford Coppola", 1972, "Crime")
movie2 = Movie.new("Parasite", "Bong Joon-ho", 2019, "Thriller")

movie1.rate_movie(5)
movie2.mark_watched
movie1.display_info
movie2.display_info

class MovieCollection
  def initialize 
    @movies = []
  end

  def add_movie(movie)
    @movies << movie
    puts "Added '#{movie.instance_variable_get(:@title)}' to collection"
  end

  def show_highly_rated
    puts "=== Highly Rated Movies (4+ stars) ==="
    @movies.each do |movie|
      if movie.is_highly_rated?
        movie.display_info
      end
    end
  end

  def show_unwatched
    puts "=== Movies to Watch ==="
    @movies.each do |movie|
      unless movie.instance_variable_get(:@watched)
        movie.display_info
      end
    end
  end
end

my_movies = MovieCollection.new
my_movies.add_movie(movie1)
my_movies.add_movie(movie2)

movie3 = Movie.new("Citizen Kane", "Orson Welles", 1941, "Drama")
my_movies.add_movie(movie3)

my_movies.show_highly_rated
my_movies.show_unwatched
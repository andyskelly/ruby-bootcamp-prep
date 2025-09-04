class Song
  def initialize(title, artist, genre, year)
    @title = title
    @artist = artist
    @genre = genre
    @year = year
    @rating = 0
  end

  def display_info
    # puts "#{@title} by #{@artist} #{@genre}, #{@year}) - Rating: #{@rating}/5"
      puts "#{@title} by #{@artist} (#{@genre}, #{@year}) - Rating: #{@rating}/5"
  end

  def rate_song(rating)
    if rating >= 1 && rating <= 5
      @rating = rating
      puts "Rated '#{@title}' as #{@rating}/5"
    end
end

  def is_genre?(check_genre)
    return @genre == check_genre
  end

  def is_highly_rated?
    return @rating >= 4
  end
end

class Album
  def initialize(title, artist, year)
    @title = title
    @artist = artist
    @year = year
    @songs = []
  end

  def add_song(song)
    @songs << song
    # puts "Added '#{song.instance_variable_get(:@title)}' to album #{@title}'" ###extra quote
      puts "Added '#{song.instance_variable_get(:@title)}' to album '#{@title}'"

  end

  # def display_info
  #   puts "=== #{@title} by #{@artist} (#{@year}) ==="
  #   puts "#{@songs.length} songs:"
  #   @songs.each_with_index do |song, index|
  #     puts "  #{index + 1}. #{song.display_info}"
  #   end
  # end
  
  def display_info
    puts "=== #{@title} by #{@artist} (#{@year}) ==="
    puts "#{@songs.length} songs:"
    @songs.each_with_index do |song, index|
      puts "  #{index + 1}. #{song.instance_variable_get(:@title)}"
    end
  end

  # def display_info
  #   puts "=== #{@title} by #{@artist} (#{@year}) ==="
  #   puts "=== #{@songs.length} songs:"
  #   @songs.each_with_index do |song, index|
  #     puts "  #{index + 1}. #{song.instance_variable_get(:@title)}"
  #   end
  # end

  def total_duration_minutes
    @songs.length * 3.5
  end
end

class MusicCollection
  def initialize()
    @songs = []
  end
 

  def add_song(song)
    @songs << song
    puts "Added '#{song.instance_variable_get(:@title)}' to collection"
  end

  def show_all_songs
    puts "=== Music Collection ==="
    @songs.each do |song|
      song.display_info
    end
  end

    def songs_by_genre(genre)
      matching_songs = @songs.select { |song| song.is_genre?(genre) }
      puts "=== #{genre} Songs ==="
      matching_songs.each { |song| song.display_info }
    end

    def highly_rated_songs
    puts "===Highly Rated Songs ==="
    @songs.each do |song|
        if song.is_highly_rated?
        song.display_info
        end
      end
    end
  end


##this was my typing with errors/typos
# class Artist
#   def initialize(name, genre)
#     @name = name
#     @genre = genre
#     @albums = []
#   end
#   def add_album(album)
#   @albums << album
#   puts "Added album '#{album.instance_variable_get(:@title)}' to #{@name}'s discography"
#   end
#   def display_discography
#     puts "=== #{@name} (#{genre}) ==="
#     puts "#{albums.length} albums"
#     @albums.each_with_index do |album, index|
#       puts "  #{index + 1}. #{album.instance_variable_get(:@title)} (#{album.instance_variable_get(:@year)})"
#     end
#   end

class Artist
  def initialize(name, genre)
    @name = name
    @genre = genre
    @albums = []
  end
  
  def add_album(album)
    @albums << album
    puts "Added album '#{album.instance_variable_get(:@title)}' to #{@name}'s discography"
  end
  
  def display_discography
    puts "=== #{@name} (#{@genre}) ==="
    puts "#{@albums.length} albums:"
    @albums.each_with_index do |album, index|
      puts "  #{index + 1}. #{album.instance_variable_get(:@title)} (#{album.instance_variable_get(:@year)})"
    end
  end
  
  def total_songs
    @albums.sum { |album| album.instance_variable_get(:@songs).length }
  end
end




  song1 = Song.new("Bohemian Rhapsody", "Queen", "Rock", "1975")
song2 = Song.new("Billie Jean", "Michael Jackson", "Pop", "1983")

song1.display_info
song2.display_info

puts "Is song1 rock? #{song1.is_genre?("Rock")}"

song1.rate_song(5)
song2.rate_song(4)

puts "\nAfter rating:"
song1.display_info
song2.display_info

puts "Is song1 highly rated? #{song1.is_highly_rated?}"
puts "Is song2 highly rated? #{song2.is_highly_rated?}"

# Test the MusicCollection
puts "\n=== Testing Music Collection ==="
my_collection = MusicCollection.new

my_collection.add_song(song1)
my_collection.add_song(song2)

# Add a third song for more interesting results
song3 = Song.new("Stairway to Heaven", "Led Zeppelin", "Rock", "1971")
song3.rate_song(5)
my_collection.add_song(song3)

puts "\n"
my_collection.show_all_songs

puts "\n"
my_collection.songs_by_genre("Rock")

puts "\n"
my_collection.highly_rated_songs

#test album class
puts "\n=== Testing Albums ==="
album1 = Album.new("A Night at the Opera", "Queen", 1975)
album1.add_song(song1)

album1.display_info
puts "Duration: #{album1.total_duration_minutes} minutes"

# Test album with multiple songs
puts "\n=== Testing Multi-Song Album ==="
album2 = Album.new("Thriller", "Michael Jackson", 1982)
album2.add_song(song2)  # Billie Jean

# Create another Michael Jackson song
song4 = Song.new("Beat It", "Michael Jackson", "Pop", 1982)
song4.rate_song(5)
album2.add_song(song4)

album2.display_info
puts "Duration: #{album2.total_duration_minutes} minutes"

# Test Artist class
puts "\n=== Testing Artists ==="
queen = Artist.new("Queen", "Rock")
michael = Artist.new("Michael Jackson", "Pop")

queen.add_album(album1)    # A Night at the Opera
michael.add_album(album2)  # Thriller

queen.display_discography
puts "Total songs: #{queen.total_songs}"

puts "\n"
michael.display_discography
puts "Total songs: #{michael.total_songs}"
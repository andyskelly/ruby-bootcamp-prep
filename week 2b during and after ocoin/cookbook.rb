class Publication
  def initialize(title, year)
    @title = title
    @year = year
    @borrowed = false
  end

  def display_info
    puts "#{@title} (#{@year})"
  end

  def borrow
    @borrowed = true
    puts "#{@title} has been borrowed"
  end

  def return_item
    @borrowed = false
    puts "#{@title} has been returned"
  end

  def available?
    !@borrowed
  end
end

class Book < Publication
  def initialize(title, author, year, pages)
    super(title, year)
    @author = author
    @pages = pages
  end

  def display_info
    super
    puts "Author: #{@author}, Pages: #{@pages}"
  end
end

class Magazine < Publication
  def initialize(title, issue, year)
    super(title, year)
    @issue = issue
  end

  def display_info
    super
    puts "Issue: #{@issue}"
  end
end

class Library
  def initialize
    @publications = []
  end

  def add_publication(publication)
    @publications << publication
    puts "Added '#{publication.instance_variable_get(:@title)}' to library"
  end

  def show_all
    puts "=== Library Catalog ==="
    @publications.each_with_index do |pub, index|
      puts "#{index + 1}. #{pub.instance_variable_get(:@title)}"
    end
end

def show_available
  puts "=== Available Items ==="
  @publications.each do |pub|
    if pub.available?
      pub.display_info
    end
  end
end

def show_borrowed
  puts "=== Borrowed Items ==="
  @publications.each do |pub|
    unless pub.available?
      pub.display_info
    end
  end
end
end

book = Book.new("1984", "George Orwell", 1949, 328)
magazine = Magazine.new("Time", "December 2024", 2024)

book.display_info
puts "Available? #{book.available?}"

magazine.display_info

library = Library.new
library.add_publication(book)
library.add_publication(magazine)
library.show_available
book.borrow
library.show_available
library.show_borrowed
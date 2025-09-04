class Book
  def initialize (title, author, pages)
    @title = title
    @author = author
    @pages = pages
  end

  def is_long?
    return @pages > 300
  end

  def display_info
    puts "#{@title} by #{@author} - #{@pages} pages"
  end
end

class BookCollection
  def initialize
    @books = []
  end

  def add_book(book)
    @books << book 
    puts "Added '#{book.instance_variable_get(:@title)}' to library"
  end

  def show_all_books
    puts "=== My Library ==="
    @books.each_with_index do |book, index|
      puts "#{index +1}. #{book.instance_variable_get(:@title)} by #{book.instance_variable_get(:@author)}"

  end
end


def show_long_books
  puts "=== Long Books (300+ pages) ==="
  @books.each do |book| # <- Fixed .each_do to .each do
    if book.is_long?
      book.display_info # <- Removed the extra ? line
    end
  end
end

def show_short_books # <- Added missing method
  puts "=== Short Books (under 300 pages) ==="
  @books.each do |book|
    unless book.is_long?
      book.display_info
    end
  end
end

def count_books # <- Moved inside class
  puts "Total books in library: #{@books.length}"
end
end # <- 




book1 = Book.new("1984", "George Orwell", 328)
book1.display_info
book2 = Book.new("The Great Gatsby", "F. Scott Fitzgerald", 180)
book2.display_info
puts "Is it a long book? #{book1.is_long?}"
puts "Is it a long book? #{book2.is_long?}"

my_library = BookCollection.new
my_library.add_book(book1)
my_library.add_book(book2)
my_library.show_all_books
my_library.show_long_books
my_library.show_short_books
my_library.count_books
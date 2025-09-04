class BrewBatch
    def initialize(name, style, brew_date)
      @name = name
      @style = style
      @brew_date = brew_date
      @status = "brewing"
      @original_gravity = nil
      @final_gravity = nil
    end

    def set_original_gravity(og)
      @original_gravity = og
      @status = "fermenting"
      puts "Set OG for #{@name}: #{og} - now fermenting"
    end

    def set_final_gravity(fg)
      @final_gravity = fg
      @status = "ready"
      puts "Set FG for #{@name}: #{fg} - fermentation complete"
    end

      def calculate_abv
        if @original_gravity && @final_gravity
          return (@original_gravity - @final_gravity) * 131.25
        else
          return nil
        end
    end
  
    def display_info
      puts "#{@name} (#{@style}) - brewed #{@brew_date}"
      puts "Status: #{@status}"

      if calculate_abv
      puts "ABV: #{calculate_abv.round(1)}%"
      else 
        puts "ABV: Incomplete - need both gravity readings"
    end
  end
end

monday_batch = BrewBatch.new("Kolsch", "German Lager", "2024-12-09")
monday_batch.display_info

monday_batch.set_original_gravity(1.048)
monday_batch.set_final_gravity(1.008)
monday_batch.display_info

class BrewLog
  def initialize
    @batches = []
  end

  def add_batch(batch)
    @batches << batch
    puts "Added #{batch.instance_variable_get(:@name)} to brew log"
  end

  def show_all_batches
    puts "=== Brew Log ==="
    @batches.each_with_index do |batch, index|
      puts "#{index + 1}. #{batch.instance_variable_get(:@name)} - #{batch.instance_variable_get(:@status)}"
    end
  end

  def show_ready_batches
    puts "=== Ready to Drink ==="
    @batches.each do |batch|
      if batch.instance_variable_get(:@status) == "ready"
        batch.display_info
      end
    end
  end
end

brew_log = BrewLog.new
brew_log.add_batch(monday_batch)

tuesday_batch = BrewBatch.new("IPA", "American IPA", "2024-12-10")
tuesday_batch.set_original_gravity(1.065)
brew_log.add_batch(tuesday_batch)

brew_log.show_all_batches
brew_log.show_ready_batches
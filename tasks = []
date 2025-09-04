tasks = []

while true
  puts "=== Task Manager ==="
  puts "1. Add Task"
  puts "2. Show Tasks"
  puts "3. Remove Task"
  puts "4. Quit"
  puts "Choose an option."
  choice = gets.chomp

  if choice == "1"
    puts "What task do you want to add?"
    task = gets.chomp
    tasks << task
    puts "Added task: #{task}"

  elsif choice == "2"
    puts "Your Tasks:"
    puts tasks
  elsif choice == "3"
    puts "Your current tasks"
    puts tasks
    puts "Which task do you want to remove?"
    task_to_remove = gets.chomp
    if tasks.include?(task_to_remove)
      tasks.delete(task_to_remove)
      puts "Removed task: #{task_to_remove}"
    else
      puts "Task not found!"
    end
  elsif choice == "4"
    puts "Goodbye"
    break # Exit the loop
  else
    puts "Invalid choice, try again"
  end
end

# puts "=== Task Manager ==="
# puts "1. Add task"
# puts "2. Show tasks"
# puts "3. Remove task"
# puts "4. Quit"
# puts "Choose an option:"
# choice = gets.chomp
# puts "You chose: #{choice}"
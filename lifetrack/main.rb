require_relative "event"
require_relative "event_router"
require_relative "handlers/console_handler"
require_relative "handlers/file_handler"
require_relative "handlers/html_handler"

router = EventRouter.new

router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(HtmlHandler.new)

loop do
  puts "\n=== LifeTrack ==="
  puts "1. Work Session"
  puts "2. Study Session"
  puts "3. Exercise Session"
  puts "4. Meal"
  puts "5. Exit"

  print "Choose: "
  choice = gets.chomp.to_i

  break if choice == 5

  types = {
    1 => "WORK",
    2 => "STUDY",
    3 => "EXERCISE",
    4 => "MEAL"
  }

  print "Description: "
  description = gets.chomp

  print "Duration (minutes): "
  duration = gets.chomp.to_i

  event = Event.new(
    types[choice],
    description,
    duration
  )

  router.dispatch(event)

  puts "✓ Event logged."
end
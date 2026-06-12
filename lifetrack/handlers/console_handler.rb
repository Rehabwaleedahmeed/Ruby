require_relative "handler"

class ConsoleHandler < Handler
  def handle(event)
    puts "[#{event.timestamp.strftime('%Y-%m-%d %H:%M')}] " \
         "#{event.type} - #{event.description} " \
         "(#{event.duration} min)"
  end
end
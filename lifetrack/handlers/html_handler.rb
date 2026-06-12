require_relative "handler"

class HtmlHandler < Handler
  @@events = []

  def handle(event)
    @@events << event

    html = <<~HTML
      <html>
      <body>
      <h1>LifeTrack Dashboard</h1>
      <ul>
    HTML

    @@events.each do |e|
      html += "<li>#{e.type} - #{e.description} (#{e.duration} min)</li>\n"
    end

    html += <<~HTML
      </ul>
      </body>
      </html>
    HTML

    File.write("dashboard.html", html)
  end
end
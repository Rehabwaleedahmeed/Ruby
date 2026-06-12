scores = []
print "How many scores? "
count = gets.chomp.to_i
count.times do |i|
  print "Enter score #{i + 1}: "
  score = gets.chomp.to_f
  while score < 0 || score > 100
    print "Enter a value between 0 and 100: "
    score = gets.chomp.to_f
  end
  scores << score
end

average = scores.sum / scores.length
highest = scores.max
lowest = scores.min

grade =
  if average >= 90
    "A"
  elsif average >= 80
    "B"
  elsif average >= 70
    "C"
  elsif average >= 60
    "D"
  else
    "F"
  end

puts "\nResults:"
puts "  Average : #{average.round(2)}"
puts "  Grade   : #{grade}"
puts "  Highest : #{highest}"
puts "  Lowest  : #{lowest}"
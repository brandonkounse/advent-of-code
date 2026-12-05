# frozen_string_literal: true

ids = Hash.new(0)

File.foreach(File.join(__dir__, 'day1_input.txt'), chomp: true) { |line| ids[line.to_i] += 1 }

sorted = ids.sort_by { |_key, value| -value }
highest = sorted.first(3).to_h.keys
lowest = sorted.last(3).to_h.keys

puts("Part 1 answer: #{highest[0] * highest[1] * highest[2]}")
puts("Part 2 answer: #{lowest[0] * lowest[1] * lowest[2]}")

input = '[oct] [1->9] [*9] [*5] [/3] [6] [bksp] [9] [0->2]'

def button_press(screen, button)
  button = button.delete_prefix('[').delete_suffix(']')
  last_ele = button[button.length - 1]

  if button.include?('->')
    screen = screen.to_s.gsub(button[0], button[last_ele])
  elsif button.include?('*')
    screen *= button[last_ele].to_i
  elsif button.include?('/')
    screen /= button[last_ele].to_i
  elsif button.include?('bksp')
    screen = if screen.to_s.length == 1
               0
             else
               screen.to_s[0...screen.to_s.length - 1]
             end
  elsif button.include?('oct')
    screen = screen.to_s(8).to_i
  else
    screen = if screen.zero?
               button
             else
               screen.to_s << button
             end
  end
  screen.to_i
end

buttons = input.split(' ')
seen = Hash.new(nil)

(0..buttons.length - 1).each do |first|
  (0..buttons.length - 1).each do |second|
    (0..buttons.length - 1).each do |third|
      arr = [buttons[first], buttons[second], buttons[third]]
      next if seen[arr] == true

      seen[arr] = true
    end
  end
end

sum = 0
numbers = []
seen.each_key do |key|
  screen = 0
  key.each do |btn|
    screen = button_press(screen, btn)
    numbers << screen
  end
end

numbers.uniq.each { |number| sum += number }

puts("Part 1 answer: #{sum}")

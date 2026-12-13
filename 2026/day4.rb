# frozen_string_literal: true

def calculate_instructions(barcode)
  num_of_instructions = 1

  (num_of_instructions..barcode.length).each do |i|
    arr = Array.new(i)
    idx = 0
    conflict = false
    while idx < barcode.length
      (idx += 1; next) if barcode[idx] == '?'

      color = barcode[idx]

      if arr[idx % i].nil?
        arr[idx % i] = color
      elsif arr[idx % i] != barcode[idx]
        conflict = true
        idx = barcode.length
      end
      idx += 1
    end
    return i unless conflict
  end
end

barcodes = []
File.foreach(File.join(__dir__, 'day4_input.txt'), chomp: true) { |barcode| barcodes << barcode.chomp }

total_number_of_instructions = 0

barcodes.each_with_index do |barcode, _i|
  total_number_of_instructions += calculate_instructions(barcode)
end

barcode = barcodes.join('').strip('\n')

puts("Part 1 answer: #{total_number_of_instructions}")
puts("Part 2 answer: #{calculate_instructions(barcode)}")

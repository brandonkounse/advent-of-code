# frozen_string_literal: true

# part 2 method
def tilted_square?(corner_candidates, tree_coordinates)
  delta_x = corner_candidates[1][0] - corner_candidates[0][0]
  delta_y = corner_candidates[1][1] - corner_candidates[0][1]
  delta_between_corners = [delta_y, -delta_x]

  third_corner_x = corner_candidates[0][0] + delta_between_corners[0]
  third_corner_y = corner_candidates[0][1] + delta_between_corners[1]
  fourth_corner_x = corner_candidates[1][0] + delta_between_corners[0]
  fourth_corner_y = corner_candidates[1][1] + delta_between_corners[1]

  return false if [third_corner_x, third_corner_y, fourth_corner_x, fourth_corner_y].any?(&:negative?)

  third_corner_exists = tree_coordinates[third_corner_x]&.key?(third_corner_y)
  fourth_corner_exists = tree_coordinates[fourth_corner_x]&.key?(fourth_corner_y)
  return true if third_corner_exists && fourth_corner_exists

  false
end

forest = []
File.foreach(File.join(__dir__, 'day3_input.txt'), chomp: true) { |line| forest << line.chomp }

tree_coordinates = []
part_1_squares = 0
part_2_squares = 0

forest.each do |line|
  trees = {}

  line.each_char.with_index do |char, j|
    trees[j] = true if char == '#'
  end

  tree_coordinates << trees
end

# part 1 implementation
tree_coordinates.each_with_index do |tree_row, row_idx|
  tree_columns = tree_row.keys
  last_tree_in_row = tree_row.length - 1

  tree_columns.each_with_index do |col, idx|
    next if idx == last_tree_in_row

    i = idx
    until i == last_tree_in_row
      square_width = (col - tree_columns[i + 1]).abs
      break if row_idx + square_width >= tree_coordinates.length

      square_bottom_coordinates = tree_coordinates[row_idx + square_width]
      part_1_squares += 1 if square_bottom_coordinates.key?(col) && square_bottom_coordinates.key?(tree_columns[i + 1])
      i += 1
    end
  end
end

# part 2 implementation
tree_coordinates.each_with_index do |tree_row, row_idx|
  tree_row.each_key do |col|
    ((row_idx + 1)...tree_coordinates.length).each do |other_row_idx|
      tree_coordinates[other_row_idx].each_key do |other_col|
        next if other_col <= col

        corner_candidates = [[row_idx, col], [other_row_idx, other_col]]
        part_2_squares += 1 if tilted_square?(corner_candidates, tree_coordinates)
      end
    end
  end
end

puts("Part 1 answer: #{part_1_squares}")
puts("Part 2 answer: #{part_1_squares + part_2_squares}")

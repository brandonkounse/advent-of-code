# frozen_string_literal: true

def calc_dist_traveled(waypoint_a, waypoint_b)
  max_distance = 6
  return max_distance if waypoint_a == waypoint_b
  return (waypoint_a - waypoint_b).abs unless (waypoint_a - waypoint_b).positive?

  waypoint_b + (max_distance - waypoint_a)
end

waypoints = { 'r': 1, 'o': 2, 'y': 3, 'g': 4, 'b': 5, 'v': 6 }
total_waypoints_by_color = { 'r': 0, 'o': 0, 'y': 0, 'g': 0, 'b': 0, 'v': 0 }
current_waypoint = 'r'
part_1_distance_traveled = 0
part_2_distance_traveled = 0
day2_input = 'borgvbrgorgvgvovorbbbrvbvbooogooogrorgbbrrbgrrgrvogobgrggogbvvobrrgrorbrvrrbogvrvgbrovbvobogbrgbrvrrgoggvrbgvrvbrrbogorggvogvgrgrrbgbggrgvgvbgoggrggrgogogovogrobgvggrgrrvororboggbgbrrgrbbbrrovvbggoorogvogvorvbovorrbgvooobgrgbvggvvgobgvgrgvgrrrrogovbrgvgbggovbgrbogobvvbvggobobrrgoorvgbbovorrvgggogbgrrobrbboggbgrvvobgvrbrrvbbggogvogggvrooogbbooogbbbrgbgvbgrgggvgrggogrrggrorrvoobboggogvbrbrrgrrgvgggbrgrobvobvgbroobbvrrogroggovvogrvgvgboggggvbgvvvogoborggrvvorbovrrgggogggvroovoobvobbrbrbvrovvvgvgggorrobgrgrbgvovogbgogogggbbrrbrrvgbbrgbbbgrgvoovobovggggrrgbbbvgrrbgorvoboobvroggrggorovrrorgvbvgvggvgooogggorvbogbgroggovgogrorvvvgrgbvbogrrgbrgvoobggrgbbgoggbbgrgogrboorggggbvgovrvoobvbgggvogborvgvrgooobooovgggroogrggovrgbgoorgvovgroobgbgovgbgrvvgrbbbooogorvrrrvorbroovobobogvoorgrrrrorrgrggorovgvobrrrrooorobobgrrvgggobvbgrvbbroobvooroobggbooobrbobogbbbggbvrrogbgvbgvrorborgrvvvbrooogovrgbrggrrorboobbrbgrbgrgbgorrgbvobvoborbbgrgvorbvgvggrbbobrggorbrvggrogvrgbgoobvbgovvoggggbvbrbvbgbobvorvbggb'

day2_input.each_char do |char|
  part_1_distance_traveled += calc_dist_traveled(waypoints[current_waypoint.to_sym], waypoints[char.to_sym])
  current_waypoint = char

  # part 2 processing
  total_waypoints_by_color[char.to_sym] += 1
end

puts("Part 1 answer: #{part_1_distance_traveled}")

current_waypoint = 'r'

'rvbgyo'.each_char do |char|
  total_waypoints_by_color[char.to_sym].times do
    part_2_distance_traveled += calc_dist_traveled(waypoints[current_waypoint.to_sym], waypoints[char.to_sym])
    current_waypoint = char
  end
end

puts("Part 2 answer: #{part_2_distance_traveled}")

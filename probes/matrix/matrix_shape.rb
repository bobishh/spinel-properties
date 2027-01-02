# targets: Matrix#[] Matrix#column Matrix#column_count Matrix#column_size Matrix#column_vectors Matrix#component Matrix#each Matrix#each_with_index Matrix#element Matrix#empty? Matrix#find_index Matrix#index Matrix#row Matrix#row_count Matrix#row_size Matrix#row_vectors Matrix#to_a Matrix#to_matrix
require "matrix"
[Matrix.empty(0, 2), Matrix[[3, 2, 3], [4, 5, 6]]].each do |m|
  p [:shape, m.empty?, m.row_count, m.row_size, m.column_size, m.column_count]
  p [:lookup, m[-1, -1], m.element(0, 3), m.component(0, 1), m.index(3), m.find_index { |x| x == 8 }]
  p [:parts, m.row(0), m.column(1), m.row_vectors, m.column_vectors]
  p [:each, m.each(:diagonal).to_a, m.each_with_index(:upper).to_a]
  p [:array, m.to_matrix.equal?(m), m.to_a]
end

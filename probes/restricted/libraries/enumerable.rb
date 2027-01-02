# targets: Tempfile#write Tempfile#rewind Tempfile#all? Tempfile#any? Tempfile#none? Tempfile#one? Tempfile#include? Tempfile#member? Tempfile#count Tempfile#detect Tempfile#find Tempfile#find_index Tempfile#max Tempfile#min Tempfile#minmax Tempfile#min_by Tempfile#max_by Tempfile#minmax_by Tempfile#group_by Tempfile#partition Tempfile#sort Tempfile#sort_by Tempfile#tally Tempfile#uniq Tempfile#map Tempfile#collect Tempfile#compact Tempfile#collect_concat Tempfile#flat_map Tempfile#filter_map Tempfile#filter Tempfile#find_all Tempfile#select Tempfile#reject Tempfile#grep Tempfile#grep_v Tempfile#inject Tempfile#reduce Tempfile#sum Tempfile#first Tempfile#take Tempfile#drop Tempfile#take_while Tempfile#drop_while Tempfile#slice_after Tempfile#slice_before Tempfile#slice_when Tempfile#chunk Tempfile#chunk_while Tempfile#chain Tempfile#entries Tempfile#to_a Tempfile#to_set Tempfile#to_h Tempfile#zip Tempfile#lazy Tempfile#each_entry Tempfile#each_with_index Tempfile#reverse_each Tempfile#each_cons Tempfile#each_slice Tempfile#each_with_object Tempfile#cycle
require "tempfile"
def rows(file)
  file.rewind
  file
end
file = Tempfile.new("items", ".")
begin
  file.write("red\nblue\nred\n")
  p [rows(file).all? { |s| s.end_with?("\n") }, rows(file).any? { |s| s.start_with?("x") }]
  p [rows(file).none?(&:empty?), rows(file).one? { |s| s.start_with?("b") }]
  p [rows(file).include?("red\n"), rows(file).member?("red"), rows(file).count]
  p [rows(file).detect { |s| s.length == 5 }, rows(file).find(&:empty?), rows(file).find_index("blue\n")]
  p [rows(file).max, rows(file).min, rows(file).minmax]
  p [rows(file).min_by(&:length), rows(file).max_by(&:length), rows(file).minmax_by(&:length)]
  p [rows(file).group_by(&:length), rows(file).partition { |s| s.include?("r") }]
  p [rows(file).sort, rows(file).sort_by(&:length), rows(file).tally, rows(file).uniq]
  p [rows(file).map(&:chomp), rows(file).collect(&:size), rows(file).compact]
  p [rows(file).collect_concat { |s| [s[0], s.size] }, rows(file).flat_map { |s| s.chomp.chars }]
  p [rows(file).filter_map { |s| s[0] if s.length.odd? }, rows(file).filter { |s| s.start_with?("b") }]
  p [rows(file).find_all { |s| s.start_with?("r") }, rows(file).select(&:empty?), rows(file).reject(&:empty?)]
  p [rows(file).grep(/red/), rows(file).grep_v(/red/)]
  p [rows(file).inject(1) { |v,s| v * s.length }, rows(file).reduce(:+), rows(file).sum(&:size)]
  p [rows(file).first, rows(file).take(2), rows(file).drop(2)]
  p [rows(file).take_while { |s| s.include?("r") }, rows(file).drop_while { |s| s.include?("r") }]
  p [rows(file).slice_after(/blue/).to_a, rows(file).slice_before(/blue/).to_a]
  p [rows(file).slice_when { |s,t| s < t }.to_a, rows(file).chunk { |s| s[0] }.to_a]
  p [rows(file).chunk_while { |s,t| s > t }.to_a, rows(file).chain(["last"]).to_a]
  p [rows(file).entries, rows(file).to_a, rows(file).to_set.to_a.sort, rows(file).to_h { |s| [s.chomp, s.length] }]
  p [rows(file).zip([1, 2]), rows(file).lazy.map(&:chomp).take(1).force]
  p [rows(file).each_entry.to_a, rows(file).each_with_index.to_a, rows(file).reverse_each.to_a]
  p [rows(file).each_cons(2).to_a, rows(file).each_slice(2).to_a]
  p rows(file).each_with_object(+"") { |s,out| out << s[0] }
  p rows(file).cycle(2).to_a
ensure
  file.close!
end

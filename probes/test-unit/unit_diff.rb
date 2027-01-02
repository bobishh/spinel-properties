# targets: Test::Unit::Diff.diff Test::Unit::Diff.fold Test::Unit::Diff.folded_readable Test::Unit::Diff.need_fold? Test::Unit::Diff.readable Test::Unit::Diff.unified Test::Unit::Diff::ReadableDiffer#diff Test::Unit::Diff::UnifiedDiffer#diff Test::Unit::Diff::SequenceMatcher#blocks Test::Unit::Diff::SequenceMatcher#grouped_operations Test::Unit::Diff::SequenceMatcher#longest_match Test::Unit::Diff::SequenceMatcher#operations Test::Unit::Diff::SequenceMatcher#ratio Test::Unit::Diff::UTF8Line#[] Test::Unit::Diff::UTF8Line#compute_width Test::Unit::Diff::UTF8Line#each Test::Unit::Diff::UTF8Line#size Test::Unit::Diff::UTF8Line#to_s Test::Unit::Diff::UTF8Line.wide_character?
require "test/unit/diff"
d = Test::Unit::Diff
x = "first\nA\nlast"
y = "first\nB\nlast"
p [:text, d.diff(d::ReadableDiffer, x, y), d.readable(x,x), d.unified(x,y)]
p [:fold, d.need_fold?("a" * 90), d.fold("a" * 90).size, d.folded_readable(x,y)]
a = x.lines
b = y.lines
p [:lines, d::ReadableDiffer.new(a,b).diff, d::UnifiedDiffer.new(a,b).diff]
m = d::SequenceMatcher.new(a,b)
p [:match, m.blocks, m.longest_match(0,3,0,3), m.operations, m.grouped_operations(0), m.ratio]
l = d::UTF8Line.new("a漢!")
v = []
l.each { |cp| v << cp }
p [:width, l.size, l[1], l.to_s, l.compute_width(0,3), d::UTF8Line.wide_character?(v[1]), v]

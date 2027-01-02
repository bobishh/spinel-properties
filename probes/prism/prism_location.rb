# targets: Prism::Location#== Prism::Location#adjoin Prism::Location#cached_end_code_units_column Prism::Location#cached_end_code_units_offset Prism::Location#cached_start_code_units_column Prism::Location#cached_start_code_units_offset Prism::Location#chop Prism::Location#comments Prism::Location#copy Prism::Location#deconstruct_keys Prism::Location#end_character_column Prism::Location#end_character_offset Prism::Location#end_code_units_column Prism::Location#end_code_units_offset Prism::Location#end_column Prism::Location#end_line Prism::Location#end_offset Prism::Location#inspect Prism::Location#join Prism::Location#leading_comment Prism::Location#leading_comments Prism::Location#length Prism::Location#pretty_print Prism::Location#slice Prism::Location#slice_lines Prism::Location#source_lines Prism::Location#start_character_column Prism::Location#start_character_offset Prism::Location#start_code_units_column Prism::Location#start_code_units_offset Prism::Location#start_column Prism::Location#start_line Prism::Location#start_line_slice Prism::Location#start_offset Prism::Location#trailing_comment Prism::Location#trailing_comments Prism::Result#code_units_cache
require "prism"
require "pp"
r = Prism.parse("# head\n  é = 45 # tail\n")
n = r.value.statements.body.first
loc = n.name_loc
other = n.value.location
encoding = Encoding::UTF_16LE
cache = r.code_units_cache(encoding)
p [:span, loc.start_line, loc.end_line, loc.start_column, loc.end_column, loc.start_offset, loc.end_offset, loc.length]
p [:characters, loc.start_character_column, loc.end_character_column, loc.start_character_offset, loc.end_character_offset]
p [:units, loc.start_code_units_column(encoding), loc.end_code_units_column(encoding), loc.start_code_units_offset(encoding), loc.end_code_units_offset(encoding)]
p [:cached, loc.cached_start_code_units_column(cache), loc.cached_end_code_units_column(cache), loc.cached_start_code_units_offset(cache), loc.cached_end_code_units_offset(cache)]
p [:text, loc.slice, loc.slice_lines, loc.start_line_slice, loc.source_lines, loc.inspect, loc.deconstruct_keys(nil).keys]
p [:edit, loc.copy == loc, loc == other, loc.join(other).slice, loc.adjoin("=").slice, other.chop.slice]
loc.leading_comment(r.comments.first)
loc.trailing_comment(r.comments.last)
p [:comments, loc.comments.map(&:slice), loc.leading_comments.map(&:slice), loc.trailing_comments.map(&:slice)]
out = +""
q = PP.new(out)
loc.pretty_print(q)
q.flush
p [:pretty, out]
begin
  p [:reversed, other.join(loc).slice]
rescue RuntimeError => e
  p [:reversed, e.class]
end

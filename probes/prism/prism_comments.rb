# targets: Prism.parse_comments Prism::Comment#deconstruct_keys Prism::Comment#location Prism::Comment#slice Prism::EmbDocComment#inspect Prism::EmbDocComment#trailing? Prism::InlineComment#inspect Prism::InlineComment#trailing? Prism::MagicComment#deconstruct_keys Prism::MagicComment#inspect Prism::MagicComment#key Prism::MagicComment#key_loc Prism::MagicComment#value Prism::MagicComment#value_loc Prism::Result#comments Prism::Result#data_loc Prism::Result#magic_comments Prism::ParseResult#attach_comments! Prism::ParseResult#mark_newlines!
require "prism"
code = "# frozen_string_literal: true\n=begin\nnote\n=end\nx = 1 # tail\n__END__\ndata"
r = Prism.parse(code)
p [:comments, r.comments.map(&:slice), Prism.parse_comments(code).map(&:slice), r.data_loc.slice]
r.comments.each do |c|
  p [:comment, c.class, c.location.start_line, c.slice, c.trailing?, c.inspect, c.deconstruct_keys(nil).keys]
end
r.magic_comments.each do |c|
  p [:magic, c.key, c.value, c.key_loc.slice, c.value_loc.slice, c.inspect, c.deconstruct_keys(nil).keys]
end
r.attach_comments!
r.mark_newlines!
n = r.value.statements.body.first
p [:attached, n.leading_comments.map(&:slice), n.trailing_comments.map(&:slice), n.newline?]

# targets: CSV::Parser.eof? CSV::Parser#column_separator CSV::Parser#field_size_limit CSV::Parser#header_row? CSV::Parser#headers CSV::Parser#liberal_parsing? CSV::Parser#line CSV::Parser#lineno CSV::Parser#max_field_size CSV::Parser#parse CSV::Parser#quote_character CSV::Parser#return_headers? CSV::Parser#row_separator CSV::Parser#skip_blanks? CSV::Parser#skip_lines CSV::Parser#unconverted_fields? CSV::Parser#use_headers?
require "csv"
src = StringIO.new("x;x\n\n1;\"two\nlines\"\n")
csv = CSV.new(src, headers: true, col_sep: ";", max_field_size: 16, skip_blanks: true)
parser = csv.send(:parser)
p [:options, parser.column_separator, parser.row_separator, parser.quote_character, parser.skip_lines, parser.skip_blanks?]
p [:limits, parser.field_size_limit, parser.max_field_size, parser.liberal_parsing?, parser.unconverted_fields?]
p [:headers, parser.use_headers?, parser.header_row?, parser.return_headers?, parser.headers]
parser.parse { |row| p [:row, row.fields, parser.line, parser.lineno, parser.headers] }
p [:end, CSV::Parser.eof?(src), parser.header_row?]

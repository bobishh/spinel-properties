# targets: CSV#col_sep CSV#encoding CSV#field_size_limit CSV#force_quotes? CSV#header_row? CSV#headers CSV#inspect CSV#liberal_parsing? CSV#max_field_size CSV#quote_char CSV#return_headers? CSV#row_sep CSV#skip_blanks? CSV#skip_lines CSV#unconverted_fields? CSV#write_headers?
require "csv"
csv = CSV.new("id;id\n\n1;2", col_sep: ";", headers: true, skip_blanks: true, max_field_size: 8)
p [:format, csv.col_sep, csv.row_sep, csv.encoding, csv.quote_char, csv.force_quotes?, csv.inspect]
p [:limits, csv.field_size_limit, csv.max_field_size, csv.liberal_parsing?, csv.skip_blanks?, csv.skip_lines]
p [:first, csv.header_row?, csv.headers, csv.return_headers?, csv.unconverted_fields?, csv.write_headers?]
p [:after, csv.shift.to_a, csv.header_row?, csv.headers]

# targets: CSV#convert CSV#converters CSV#header_convert CSV#header_converters
require "csv"
csv = CSV.new("A,B\n01,2.5\n,42\n", headers: true, unconverted_fields: true)
csv.header_convert(:symbol)
csv.convert(:integer)
p [:names, csv.converters, csv.header_converters]
csv.each { |row| p [row.headers, row.fields, row.unconverted_fields] }

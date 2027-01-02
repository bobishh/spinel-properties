# targets: String#parse_csv
require "csv"
["", "a,b,", "a,\"b,c\"", "\"a\nb\",c", "\"bad"].each do |input|
  begin
    p [:csv, input, input.parse_csv]
  rescue CSV::MalformedCSVError => e
    p [:csv, input, e.class]
  end
end

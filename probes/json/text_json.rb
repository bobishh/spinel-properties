# targets: Regexp#as_json Regexp#to_json Regexp.json_create String#to_json_raw String#to_json_raw_object String.json_create Symbol#as_json Symbol#to_json Symbol.json_create
require "json/add/core"
["".b, "é\0".b, "\xFF".b].each do |s|
  raw = s.to_json_raw_object
  p [:string, raw, s.to_json_raw, String.json_create(raw).bytes]
end
[/x/i, /a\/b/m].each do |re|
  data = re.as_json
  p [:regexp, data, re.to_json, Regexp.json_create(data) == re]
end
[:plain, :"", :"x y"].each do |sym|
  data = sym.as_json
  p [:symbol, data, sym.to_json, Symbol.json_create(data) == sym]
end

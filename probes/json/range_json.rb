# targets: Range#as_json Range#to_json Range.json_create
require "json/add/core"
[(1..3), (3...3), ("a"..."d")].each do |r|
  record = r.as_json
  p [:range, record, r.to_json, Range.json_create(record) == r]
end

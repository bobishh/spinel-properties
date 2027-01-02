# targets: JSON.load_file JSON.load_file! JSON::Coder#load_file JSON::Coder#dump JSON::Coder#load JSON::Coder#generate JSON::Coder#parse
require "json"
c = JSON::Coder.new(symbolize_names: true, create_additions: false)
text = c.dump({"k" => [nil, false]})
File.write("doc", text)
p [:file, c.load_file("doc"), JSON.load_file("doc"), JSON.load_file!("doc")]
p [:round, c.load(text), c.parse(text), c.generate([1, nil])]
begin
  JSON.load_file("missing")
rescue Errno::ENOENT => e
  p [:missing, e.class]
end

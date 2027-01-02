# targets: Psych.load_file Psych.safe_load_file Psych.unsafe_load_file Psych.parse_file
require "psych"
require "tmpdir"
Dir.mktmpdir("yaml_read") do |dir|
  file = File.join(dir, "example.yml")
  File.write(file, "--- [1, false, null]\n")
  p [:read, Psych.load_file(file), Psych.safe_load_file(file), Psych.unsafe_load_file(file), Psych.parse_file(file).to_ruby]
  File.write(file, "")
  p [:empty, Psych.load_file(file), Psych.safe_load_file(file), Psych.unsafe_load_file(file), Psych.parse_file(file)]
end

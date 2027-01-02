# targets: Prism.dump Prism.load Prism.parse_stream Prism.profile
require "prism"
require "stringio"
["", "v = [1, 2]\nv.last", "x = "].each do |code|
  encoded = Prism.dump(code)
  restored = Prism.load(code, encoded)
  streamed = Prism.parse_stream(StringIO.new(code))
  p [:restore, code, encoded.encoding.name, restored.success?, restored.value === streamed.value]
  p [:diagnostics, restored.errors.map(&:type), streamed.errors.map(&:type), Prism.profile(code)]
end

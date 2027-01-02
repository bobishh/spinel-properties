# targets: Minitest::Guard#jruby? Minitest::Guard#mri? Minitest::Guard#osx? Minitest::Guard#windows? Minitest::BacktraceFilter#filter Minitest::BacktraceFilter#regexp Minitest::BacktraceFilter#regexp= Minitest.backtrace_filter Minitest.backtrace_filter= Minitest.filter_backtrace Minitest::Compress#compress
require "minitest"
g = Object.new.extend(Minitest::Guard)
["java", "x86-mingw", "arm-darwin", "ruby 4"].each do |name|
  p [name, g.jruby?(name), g.mri?(name), g.osx?(name), g.windows?(name)]
end
f = Minitest::BacktraceFilter.new
f.regexp = /internal/
Minitest.backtrace_filter = f
p [:filter, f.regexp, f.filter(["internal:1","here:2"]), Minitest.backtrace_filter.equal?(f), Minitest.filter_backtrace(["here:2","internal:1"])]
p [:repeat, Object.new.extend(Minitest::Compress).compress(["abc", "abc", "xyz"])]

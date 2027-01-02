# targets: Warning#warn Warning.[] Warning.[]= Warning.categories
require "stringio"
before = Warning[:deprecated]
saved = $stderr
capture = StringIO.new
p [:known, Warning.categories.include?(:deprecated), Warning.categories.include?(:absent)]
begin
  $stderr = capture
  Warning[:deprecated] = false
  Warning.warn("hidden\n", category: :deprecated)
  Warning[:deprecated] = true
  Warning.warn("shown\n", category: :deprecated)
  begin
    Warning[:absent]
  rescue ArgumentError => e
    p [:unknown, e.class]
  end
ensure
  $stderr = saved
  Warning[:deprecated] = before
end
p [:messages, capture.string, Warning[:deprecated] == before]

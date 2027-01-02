# targets: Test::Unit::Assertions::AssertExceptionHelper#expected? Test::Unit::Assertions::AssertExceptionHelper#expected_exceptions Test::Unit::Assertions::AssertExceptionHelper::WrappedException#exception Test::Unit::Assertions::AssertExceptionHelper::WrappedException#inspect Test::Unit::Assertions::AssertExceptionHelper::WrappedException#method_missing Test::Unit::Assertions::ThrowTagExtractor#extract_tag
require "test/unit/assertions"
a = Test::Unit::Assertions
h = a::AssertExceptionHelper.new(Object.new.extend(a), [ArgumentError])
e = ArgumentError.new("bad")
p [:expected, h.expected_exceptions, h.expected?(e), h.expected?(RuntimeError.new)]
w = a::AssertExceptionHelper::WrappedException.new(e)
p [:wrapped, w.exception.equal?(e), w.inspect, w.method_missing(:message)]
begin
  throw :missing, 3
rescue UncaughtThrowError => err
  p [:uncaught, a::ThrowTagExtractor.new(err).extract_tag]
end

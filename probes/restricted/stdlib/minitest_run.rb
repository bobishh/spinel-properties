# targets: Minitest.load Minitest.run Minitest::Assertions#capture_subprocess_io
ENV["MT_CPU"] = "1"
ENV["MT_NO_PLUGINS"] = "1"
require "minitest"
require "stringio"
Minitest.load(:pride)
p Minitest.extensions.include?("pride")
class ExampleTest < Minitest::Test
  def test_addition
    assert_equal 4, 2 + 2
  end
end
test = ExampleTest.new("test_addition")
p test.capture_subprocess_io { puts "ok"; warn "message" }
previous = $stdout
buffer = StringIO.new
begin
  $stdout = buffer
  result = Minitest.run(["--seed", "42"])
ensure
  $stdout = previous
end
p [result, buffer.string.include?("1 assertions")]

# targets: Test::Unit::Util::MemoryUsage#virtual Test::Unit::Util::MemoryUsage#physical Test::Unit::Util::MemoryUsage#collected? Test::Unit::Assertions#assert_nothing_leaked_memory
require "test/unit/assertions"

# The fixture supplies readings instead of querying process statistics.
class Test::Unit::Util::MemoryUsage
  SAMPLES = [[nil, nil], [8, nil], [0, 0], [100, 10], [120, 12], [100, 10], [120, 12]]

  private

  def collect_data
    @virtual, @physical = SAMPLES.shift
  end
end

3.times do
  reading = Test::Unit::Util::MemoryUsage.new
  p [:sample, reading.virtual, reading.physical, reading.collected?]
end
check = Object.new.extend(Test::Unit::Assertions)
events = []
check.assert_nothing_leaked_memory(3) { events << :physical }
p [:under, events]
begin
  check.assert_nothing_leaked_memory(20, :virtual) { events << :virtual }
rescue Test::Unit::AssertionFailedError => e
  p [:boundary, e.class, events]
end

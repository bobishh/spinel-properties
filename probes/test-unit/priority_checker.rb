# targets: Test::Unit::Priority::Checker#setup Test::Unit::Priority::Checker#teardown Test::Unit::Priority::Checker#need_to_run?
require "test/unit/priority"

class PriorityRecords
  @records = {}

  def self.touch(key)
    @records[key] = true
  end

  def self.rm_f(key)
    @records.delete(key)
  end

  def self.exist?(key)
    @records.key?(key)
  end
end

# Scope the in-memory record store to this checker only.
class Test::Unit::Priority::Checker
  FileUtils = PriorityRecords
  File = PriorityRecords

  private

  def passed_file
    :sample
  end
end

sample = Struct.new(:priority, :passed?).new(:never, true)
checker = Test::Unit::Priority::Checker.new(sample)
p [:initial, checker.need_to_run?]
checker.teardown
p [:passed, checker.need_to_run?, PriorityRecords.exist?(:sample)]
sample.priority = :must
p [:always, checker.need_to_run?]
sample.priority = :never
checker.setup
p [:new_run, checker.need_to_run?, PriorityRecords.exist?(:sample)]
sample[:passed?] = false
checker.teardown
p [:failed, checker.need_to_run?, PriorityRecords.exist?(:sample)]

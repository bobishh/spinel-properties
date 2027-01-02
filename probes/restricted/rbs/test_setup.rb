# targets: RBS::Test.call RBS::Test.reset_suffix RBS::Test.suffix RBS::Test.suffix= RBS::Test::Observer.notify RBS::Test::Observer.register RBS::Test::SetupHelper#get_sample_size RBS::Test::SetupHelper#to_double_class RBS::Test::SetupHelper::InvalidSampleSizeError#string
require "rbs"
require "rbs/unit_test"
class SampleConfig
  include RBS::Test::SetupHelper
end
cfg = SampleConfig.new
p ["", "ALL", "1", "25"].map { |v| cfg.get_sample_size(v) }
begin
  cfg.get_sample_size("0")
rescue RBS::Test::SetupHelper::InvalidSampleSizeError => e
  p [e.class.name, e.string]
end
p [cfg.to_double_class(nil), cfg.to_double_class(" Minitest ")]
RBS::Test.suffix = "example"
p RBS::Test.suffix
RBS::Test.reset_suffix
p RBS::Test.suffix.start_with?("RBS_TEST_")
p RBS::Test.call("abc", String.instance_method(:byteslice), 0, 2)
log = []
RBS::Test::Observer.register(:sample) { |value| log << value }
RBS::Test::Observer.notify(:sample, 2)
p log

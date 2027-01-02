# targets: Gem::Deprecate#deprecate Gem::Deprecate.next_rubygems_major_version Gem::Deprecate.rubygems_deprecate Gem::Deprecate.rubygems_deprecate_command Gem::Deprecate.skip Gem::Deprecate.skip= Gem::Deprecate.skip_during
require "rubygems/deprecate"
k = Gem::Deprecate
p [:version, k.next_rubygems_major_version]
before = k.skip
begin
  k.skip = false
  k.skip_during do
    p [:within, k.skip]
    raise "stop"
  end
rescue RuntimeError
  p [:outside, k.skip]
ensure
  k.skip = before
end
class OldApi
  extend Gem::Deprecate
  def old(value); value * 2; end
  def legacy; :ok; end
  deprecate :old, :new_value, 2030, 1
  rubygems_deprecate :legacy
  rubygems_deprecate_command
end
k.skip_during { p [:old, OldApi.new.old(3), OldApi.new.legacy, OldApi.new.deprecated?] }

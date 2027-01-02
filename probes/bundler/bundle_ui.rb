# targets: Bundler.ui Bundler.ui= Bundler::RubygemsIntegration#ui= Bundler::RubygemsIntegration#validate
require "bundler"
class SilentUI
  def silence; yield; end
end
ui = SilentUI.new
Bundler.ui = ui
r = Bundler.rubygems
s = Gem::Specification.new("fixture","1.0")
s.summary = "fixture"
s.author = "A"
s.date = "2024-01-01"
p [:valid,Bundler.ui.equal?(ui),r.validate(s).class]
begin
  r.validate(Gem::Specification.new)
rescue Gem::InvalidSpecificationException => e
  p [:invalid,e.message.include?("not valid")]
end

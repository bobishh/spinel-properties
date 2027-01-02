# targets: Bundler::RubygemsIntegration#add_default_gems_to Bundler::RubygemsIntegration#undo_replacements
require "bundler"
class SyntheticRegistry < Bundler::RubygemsIntegration
  def default_stubs
    [Gem::Specification.new("fixture","1"),Gem::Specification.new("other","2")]
  end
  def post_reset_hooks; []; end
end
class LocalFixture
  def sample; :first; end
end
r = SyntheticRegistry.new
Bundler.instance_variable_set(:@rubygems,r)
a = Gem::Specification.new("fixture","3")
p [:defaults, r.add_default_gems_to([a]).values.map(&:full_name)]
r.redefine_method(LocalFixture,:sample) { :second }
p [:changed,LocalFixture.new.sample]
r.undo_replacements
p [:restored,LocalFixture.new.sample]

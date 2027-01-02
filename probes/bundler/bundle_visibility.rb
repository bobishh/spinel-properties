# targets: Bundler::RubygemsIntegration#method_visibility Bundler::RubygemsIntegration#redefine_method
require "bundler"
class FixtureApi
  def sample; :before; end
  protected
  def check; :protected; end
  private
  def hidden; :hidden; end
end
r = Bundler::RubygemsIntegration.new
api = FixtureApi.new
p [:access, [:sample,:check,:hidden].map { |m| r.method_visibility(FixtureApi,m) }, api.sample]
r.redefine_method(FixtureApi, :sample) { :changed }
r.redefine_method(FixtureApi, :hidden) { :private_changed }
p [:changed, api.sample, api.send(:hidden), FixtureApi.private_method_defined?(:hidden)]

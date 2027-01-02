# targets: Bundler.safe_load_marshal Bundler::RubygemsIntegration#fetch_all_remote_specs Bundler::RubygemsIntegration#fetch_specs
require "bundler"
class StubResponse
  def fetch_path(path)
    return Marshal.dump("bad") if path.include?("invalid")
    Marshal.dump([path.include?("prerelease") ? "early" : "stable"])
  end
end
r = Bundler.rubygems
remote = Struct.new(:uri).new("fixture/")
fetcher = StubResponse.new
p [:one, r.fetch_specs(remote,"specs",fetcher)]
p [:all, r.fetch_all_remote_specs(remote,fetcher), Bundler.safe_load_marshal(Marshal.dump([1,2]))]
begin
  r.fetch_specs(remote,"invalid",fetcher)
rescue Bundler::MarshalError => e
  p [:invalid, e.class]
end

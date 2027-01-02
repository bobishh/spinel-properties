# targets: Gem::BUNDLED_GEMS.force_activate
# A malformed name fails in Bundler's DSL before dependency resolution.
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
File.write("Gemfile", "")
begin
  Gem::BUNDLED_GEMS.force_activate("invalid gem")
rescue Bundler::GemfileError => e
  p [:invalid_name, e.class, e.message.include?("whitespace"), File.exist?("Gemfile.lock")]
end

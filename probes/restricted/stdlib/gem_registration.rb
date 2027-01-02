# targets: Gem.activate_and_load_bin_path Gem.activate_bin_path Gem.default_cert_path Gem.default_key_path Gem.finish_resolve Gem.load_bundler_extensions Gem.load_env_plugins Gem.load_plugin_files Gem.load_plugins Gem.needs Gem.prefix Gem.register_default_spec Gem.try_activate Gem::Specification#activate Gem::Specification#activate_dependencies Gem::UnknownCommandSpellChecker#corrections
require "rubygems"
require "rubygems/command_manager"
require "rubygems/unknown_command_spell_checker"
require "tmpdir"
require "fileutils"
require "did_you_mean"
p [File.basename(Gem.default_cert_path), File.basename(Gem.default_key_path),
   Gem.prefix.nil? || File.absolute_path?(Gem.prefix)]
error = Gem::UnknownCommandError.new("instal")
p Gem::UnknownCommandSpellChecker.new(error).corrections
p Gem.load_bundler_extensions(Gem::Version.new("4.0.0"))
p Gem.try_activate("fixture_missing_library")
p Gem.finish_resolve.is_a?(Array)
p Gem.needs { |set| p set.class }.is_a?(Array)
Dir.mktmpdir do |dir|
  Gem.use_paths(dir, [dir])
  spec = Gem::Specification.new do |s|
    s.name = "demo-fixture"
    s.version = "1.0"
    s.files = ["lib/demo_fixture.rb"]
    s.loaded_from = File.join(dir, "specifications", "demo-fixture-1.0.gemspec")
  end
  Gem.register_default_spec(spec)
  spec.activate_dependencies
  p [Gem.find_default_spec("demo_fixture") == spec, spec.activate, spec.activate,
     Gem.loaded_specs[spec.name] == spec]
  [:activate_bin_path, :activate_and_load_bin_path].each do |action|
    begin
      if action == :activate_bin_path
        Gem.activate_bin_path("missing-demo-fixture", "sample")
      else
        Gem.activate_and_load_bin_path("missing-demo-fixture", "sample")
      end
    rescue Gem::GemNotFoundException => e
      p [action, e.class]
    end
  end
  $LOAD_PATH.replace([dir])
  p Gem.load_plugin_files(["gemcutter-0.2.0/plugin.rb"]).size
  p [Gem.load_plugins.size, Gem.load_env_plugins.size]
end

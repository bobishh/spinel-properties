# targets: Bundler::Plugin.gemfile_install Bundler::Plugin.install Bundler::Plugin.save_plugin Bundler::Plugin.uninstall
require "bundler"
require "tmpdir"
Dir.mktmpdir do |root|
  ENV["BUNDLE_GEMFILE"] = File.join(root, "Gemfile")
  ENV["BUNDLE_USER_HOME"] = root
  File.write(ENV["BUNDLE_GEMFILE"], "")
  Bundler.ui = Bundler::UI::Silent.new
  plugins = Bundler::Plugin
  p plugins.gemfile_install {}
  begin
    plugins.install(["example"], {"branch" => "example", "ref" => "test"})
  rescue Bundler::InvalidOption => e
    p [e.class, e.message]
  end
  begin
    spec = Struct.new(:name, :full_gem_path).new("example", root)
    plugins.instance_exec(spec) { |record| save_plugin(record.name, record) }
  rescue Bundler::Plugin::PluginInstallError => e
    p [e.class, e.message.include?("plugins.rb")]
  end
  p plugins.uninstall(["missing-example"], {})
end

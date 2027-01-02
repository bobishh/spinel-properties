# targets: Bundler.auto_install Bundler.auto_switch Bundler.require Bundler.setup Bundler::RubygemsIntegration#replace_bin_path Bundler::RubygemsIntegration#replace_entrypoints Bundler::RubygemsIntegration#replace_gem Bundler::RubygemsIntegration#reverse_rubygems_kernel_mixin Bundler::RubygemsIntegration#stub_rubygems
require "bundler"
require "tmpdir"
Dir.mktmpdir do |root|
  Dir.chdir(root) do
    ENV["BUNDLE_GEMFILE"] = File.join(root, "Gemfile")
    ENV["BUNDLE_AUTO_INSTALL"] = "false"
    ENV["BUNDLE_VERSION"] = "system"
    File.write("Gemfile", "")
    p [Bundler.auto_switch, Bundler.auto_install]
    p [Bundler.setup.class, Bundler.require.map(&:name), File.file?("Gemfile.lock")]
    gems = Bundler.rubygems
    selected = Gem.loaded_specs.dup
    gems.replace_entrypoints(selected.values)
    gems.reverse_rubygems_kernel_mixin
    gems.replace_gem(selected)
    gems.replace_bin_path(selected)
    gems.stub_rubygems(selected.values)
    p gem("bundler")
  end
end

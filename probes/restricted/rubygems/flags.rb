# targets: Gem::QueryUtils#add_query_options Gem::QueryUtils#defaults_str Gem::LocalRemoteOptions#both? Gem::LocalRemoteOptions#local? Gem::LocalRemoteOptions#remote? Gem::VersionOption#add_version_option Gem::VersionOption#add_platform_option Gem::VersionOption#add_prerelease_option Gem::LocalRemoteOptions#add_local_remote_options Gem::VersionOption#get_platform_from_requirements Gem::LocalRemoteOptions#accept_uri_http Gem::LocalRemoteOptions#add_bulk_threshold_option Gem::LocalRemoteOptions#add_clear_sources_option Gem::LocalRemoteOptions#add_proxy_option Gem::LocalRemoteOptions#add_source_option Gem::LocalRemoteOptions#add_update_sources_option Gem::InstallUpdateOptions#add_install_update_options Gem::InstallUpdateOptions#install_update_options Gem::InstallUpdateOptions#install_update_defaults_str Gem::Ext::Builder#build_args= Gem::Ext::Builder#build_args Gem::Ext::Builder.shelljoin Gem::Ext::Builder.shellsplit Gem::Ext::Builder.shellsplit_command Gem::Ext::Builder.ruby Gem::Ext::Builder#builder_for Gem::Ext::Builder.class_name Gem::Ext::ExtConfBuilder.get_relative_path Gem::Ext::CargoBuilder#spec= Gem::Ext::CargoBuilder#spec Gem::Ext::CargoBuilder#build_env Gem::Ext::CargoBuilder#runner= Gem::Ext::CargoBuilder#profile= Gem::Ext::CargoBuilder#profile Gem::Ext::CargoBuilder#runner Gem::Ext::CmakeBuilder#runner= Gem::Ext::CmakeBuilder#profile= Gem::Ext::CmakeBuilder#profile Gem::Ext::CmakeBuilder#runner Gem::Ext::CargoBuilder::LinkFlagConverter.convert
require "rubygems"
require "rubygems/command"
require "rubygems/query_utils"
require "rubygems/install_update_options"
require "rubygems/ext"
require "rubygems/ext/builder"
require "rubygems/ext/cargo_builder"
require "rubygems/ext/cmake_builder"
require "rubygems/ext/ext_conf_builder"
query = Gem::Command.new("fixture").extend(Gem::QueryUtils)
query.add_query_options
query.handle_options(["--local","--exact","sample"])
p query.defaults_str,query.both?,query.local?,query.remote?
opts = Gem::Command.new("fixture").extend(Gem::VersionOption).extend(Gem::LocalRemoteOptions)
opts.add_version_option
opts.add_platform_option
opts.add_prerelease_option
opts.add_local_remote_options
opts.handle_options(["--both","--version",">=2","--prerelease","--platform","ruby"])
p opts.both?,opts.options[:version].to_s,opts.options[:prerelease],opts.get_platform_from_requirements({})
more = Gem::Command.new("options").extend(Gem::LocalRemoteOptions)
more.accept_uri_http
more.add_bulk_threshold_option
more.add_clear_sources_option
more.add_proxy_option
more.add_source_option
more.add_update_sources_option
more.handle_options(["--bulk-threshold","10","--no-update-sources"])
p Gem.configuration.bulk_threshold
install = Gem::Command.new("flags").extend(Gem::InstallUpdateOptions)
install.add_install_update_options
p install.install_update_options.keys.sort,install.install_update_defaults_str.include?("--")
k = Gem::Ext::Builder
spec = Gem::Specification.new("fixture","1")
builder = k.new(spec,[])
builder.build_args = ["--flag","two words"]
p builder.build_args,k.shellsplit(k.shelljoin(builder.build_args)),k.shellsplit_command("example 'two words'"),k.ruby.first.empty?
p builder.builder_for("extconf.rb").class_name,Gem::Ext::ExtConfBuilder.get_relative_path(+"lib/foo","lib")
cargo = builder.builder_for("Cargo.toml")
cargo.spec = spec
p cargo.spec.name,cargo.build_env["RUSTFLAGS"].include?("rubygems")
cmake = builder.builder_for("CMakeLists.txt")
[cargo,cmake].each do |compiler|
  compiler.runner = compiler.class.method(:run)
  compiler.profile = :debug
  p compiler.profile,compiler.runner.name
end
p Gem::Ext::CargoBuilder::LinkFlagConverter.convert("-Llib"),Gem::Ext::CargoBuilder::LinkFlagConverter.convert("-lz")

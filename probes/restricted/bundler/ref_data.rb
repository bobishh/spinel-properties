# targets: Bundler::Source::Git#allow_git_ops? Bundler::Source::Git#local? Bundler::Source::Git#branch Bundler::Source::Git#name Bundler::Source::Git#options Bundler::Source::Git#app_cache_dirname Bundler::Source::Git#uri Bundler::Source::Git#path Bundler::Source::Git#revision Bundler::Source::Git#cache_path Bundler::Source::Git::GitProxy#revision Bundler::Source::Git#to_s Bundler::Source::Git#ref Bundler::Source::Git#uri_with_specifiers Bundler::Source::Git.from_lock Bundler::Source::Git#== Bundler::Source::Git#glob Bundler::Source::Git#submodules Bundler::Source::Git#eql? Bundler::Source::Git#include? Bundler::Source::Git#hash Bundler::Source::Git#to_gemfile Bundler::Source::Git#to_lock Bundler::Source::Git#identifier Bundler::Source::Git#extension_dir_name Bundler::Source::Git#install_path Bundler::Source::Git::GitProxy#path= Bundler::Source::Git::GitProxy#uri= Bundler::Source::Git::GitProxy#branch= Bundler::Source::Git::GitProxy#ref= Bundler::Source::Git::GitProxy#tag= Bundler::Source::Git::GitProxy#explicit_ref= Bundler::Source::Git::GitProxy#revision= Bundler::Source::Git::GitProxy#path Bundler::Source::Git::GitProxy#uri Bundler::Source::Git::GitProxy#branch Bundler::Source::Git::GitProxy#ref Bundler::Source::Git::GitProxy#tag Bundler::Source::Git::GitProxy#explicit_ref Bundler::Source::Git::GitProxy#installed_to? Bundler::Source::Git::GitProxy#contains? Bundler::Source::Git::GitCommandError#command Bundler::Source::Git::GitProxy.reset Bundler::Source::Git#unlock! Bundler::Source::Git#cached! Bundler::Source::Git#remote! Bundler::Dsl#git Bundler::SourceList#add_git_source Bundler::Dsl#github Bundler::Plugin::SourceList#add_git_source Bundler::Plugin::Installer::Git#root Bundler::Plugin::Installer::Git#cache_path Bundler::Plugin::Installer::Git#install_path
require "rubygems"
require "bundler"
require "bundler/definition"
require "bundler/vendored_uri"
require "bundler/source/git/git_proxy"
require "bundler/plugin/source_list"
File.write("Gemfile","gem 'sample'")
url = "https://fixture.invalid/sample.git"
ref = "abc12345" * 5
opts = {"uri"=>url,"branch"=>"main","revision"=>ref}
klass = Bundler::Source::Git
first = klass.new(opts.dup)
second = klass.from_lock("remote"=>url,"branch"=>"main","revision"=>ref)
raise if first.allow_git_ops?
p [first == second,first.eql?(second),first.include?(second),first.hash == second.hash,first.to_gemfile,first.to_lock,first.to_s,first.identifier,first.uri_with_specifiers(["tag: v1"])]
p [first.app_cache_dirname,first.branch,first.cache_path.basename.to_s,first.extension_dir_name,first.glob,first.install_path.basename.to_s,first.local?,first.name,first.options.keys.sort,first.path.basename.to_s,first.ref,first.revision,first.submodules,first.uri]
proxy = klass::GitProxy.new(Pathname.new("fixture"),url,opts,ref,first)
proxy.path = Pathname.new("unused")
proxy.uri = url
proxy.branch = "stable"
proxy.ref = ref
proxy.tag = "v1"
proxy.explicit_ref = "v1"
proxy.revision = ref
p [proxy.path.to_s,proxy.uri,proxy.branch,proxy.ref,proxy.tag,proxy.explicit_ref,proxy.revision,proxy.installed_to?("unused")]
begin
  proxy.contains?(ref) # outcome=BundlerGitError
rescue Bundler::GitError => e
  p e.class.name
end
p klass::GitCommandError.new("status","unused").command
klass::GitProxy.reset
first.unlock!
first.cached!
p first.allow_git_ops?
second.remote!
p second.allow_git_ops?
dsl = Bundler::Dsl.new
dsl.git(url) { dsl.gem("demo") }
dsl.github("example/sample") { dsl.gem("sample") }
p dsl.dependencies.map(&:name)
source = Bundler::Plugin::SourceList.new.add_git_source(opts.dup)
p [source.root == Bundler::Plugin.root,source.cache_path.basename.to_s,source.install_path.basename.to_s]

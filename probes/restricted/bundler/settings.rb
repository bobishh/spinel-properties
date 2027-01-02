# targets: Bundler::Settings#[] Bundler::Settings#set_command_option_if_given Bundler::SharedHelpers#print_major_deprecations! Bundler::Settings#path Bundler::Settings::Path.new Bundler::Settings::Path#validate! Bundler::Settings::Path#explicit_path Bundler::Settings::Path#path Bundler::Settings::Path#base_path Bundler::Settings::Path#use_system_gems? Bundler::Settings::Path#system_path Bundler::Settings#temporary Bundler::Settings::Validator::Rule#validate! Bundler::Settings::Validator::Rule#k Bundler::Settings#locations Bundler::Settings#set_local Bundler::Settings#pretty_values_for Bundler::SharedHelpers#feature_deprecated! Bundler::Settings#set_global Bundler::Settings::Validator::Rule#set Bundler::Settings#validate! Bundler::SharedHelpers#bundle_bin_path Bundler::SharedHelpers#checksum_for_file Bundler::SharedHelpers#write_to_gemfile Bundler::SharedHelpers#pretty_dependency Bundler::Settings::Mirror#fallback_timeout= Bundler::Settings::Mirror#fallback_timeout Bundler::Settings::Mirror#uri Bundler::YAMLSerializer.dump Bundler::SharedHelpers#relative_gemfile_path Bundler::SharedHelpers#gemspec_path Bundler::SharedHelpers#md5_available? Bundler::SharedHelpers#ensure_same_dependencies Bundler::Settings::Path.members Bundler::Settings::Path.keyword_init? Bundler::Settings::Path.inspect Bundler::Settings::Path.[] Bundler::Settings::Path#explicit_path= Bundler::Settings::Path#system_path= Bundler::Settings::Path#base_path_relative_to_pwd Bundler::Settings.normalize_uri Bundler::Settings#mirror_for Bundler::Settings#gem_mirrors Bundler::Settings::Mirrors#for Bundler::Settings::Mirror#validate! Bundler::Settings::Mirror#valid? Bundler::Settings::Mirrors#parse Bundler::Settings::MirrorConfig#all? Bundler::Settings::MirrorConfig#uri Bundler::Settings::MirrorConfig#update_mirror Bundler::Settings::Mirrors#each Bundler::Settings::MirrorConfig#value= Bundler::Settings::MirrorConfig#uri= Bundler::Settings::MirrorConfig#value Bundler::Settings::Mirror#== Bundler::Settings::Validator::Rule#description Bundler::Settings::Validator::Rule#fail! Bundler::YAMLSerializer.load Bundler::YAMLSerializer.strip_comment Bundler::Retry.default_base_delay= Bundler::Retry.default_retries Bundler::Retry.attempts Bundler::Retry.default_attempts Bundler::Retry.default_base_delay Bundler::Retry#name= Bundler::Retry#total_runs= Bundler::Retry#current_run= Bundler::Retry#name Bundler::Retry#total_runs Bundler::Retry#current_run Bundler::Retry#attempt Bundler::Retry#attempts
require "rubygems"
require "bundler"
require "bundler/mirror"
require "bundler/settings/validator"
require "bundler/yaml_serializer"
helpers = Bundler::SharedHelpers
helpers.write_to_gemfile(Pathname.new("Gemfile"), 'gem "library"')
p [helpers.relative_gemfile_path.to_s,File.basename(helpers.gemspec_path),File.basename(helpers.bundle_bin_path)]
p [helpers.checksum_for_file(Pathname.new("Gemfile"),"SHA256").length,helpers.md5_available?]
dep = Bundler::Dependency.new("library",">= 2")
p [helpers.pretty_dependency(dep),helpers.ensure_same_dependencies("demo",[dep],[dep])]
Bundler.ui = Bundler::UI::Silent.new
helpers.feature_deprecated!("old command")
helpers.print_major_deprecations!
klass = Bundler::Settings
settings = klass.new(Pathname.new(".bundle"))
settings.set_command_option(:retry,2)
settings.set_command_option_if_given(:jobs,3)
settings.set_local("path","vendor")
settings.set_global("without","docs")
settings.validate!
p [settings.path.base_path,settings.locations(:retry),settings.pretty_values_for(:jobs)]
settings.temporary(retry: 6) { p settings[:retry] }
p settings[:retry]
path = klass::Path
p [path.members,path.keyword_init?,path.inspect]
directory = path["test",false]
directory.explicit_path = "vendor"
directory.system_path = false
directory.validate!
p [directory.explicit_path,directory.system_path,directory.path.start_with?("vendor"),directory.use_system_gems?,directory.base_path_relative_to_pwd.to_s,path.new(nil,true).use_system_gems?]
url = "https://catalog.invalid"
mirror_url = "https://mirror.invalid/"
p [klass.normalize_uri(url).to_s,settings.mirror_for(url).to_s,settings.gem_mirrors.class.name]
mirrors = klass::Mirrors.new
mirrors.parse("mirror.catalog.invalid",mirror_url)
mirrors.each { |k,v| p [k,v] }
mirror = mirrors.for(url)
mirror.fallback_timeout = false
entry = klass::MirrorConfig.new("mirror.all",url)
entry.value = mirror_url
entry.uri = url
entry.update_mirror(mirror)
mirror.validate!
p [entry.all?,entry.uri,entry.value,mirror.uri.to_s,mirror.valid?,mirror.fallback_timeout,mirror == klass::Mirror.new(mirror_url)]
rule = klass::Validator::Rule.new(["jobs"],"positive value") { |key,value,params| set(params,key,value) }
config = {}
rule.validate!("jobs",2,config)
p [rule.description,rule.k("jobs"),config]
begin
  rule.fail!("jobs",0,"minimum 1") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
serializer = Bundler::YAMLSerializer
data = {"jobs"=>"2","sources"=>["one","two"]}
p [serializer.load(serializer.dump(data)),serializer.strip_comment("jobs: 2 # note")]
r = Bundler::Retry
r.default_base_delay = 0.0
p [r.default_retries,r.attempts,r.default_attempts,r.default_base_delay]
job = r.new("read",nil,1)
job.name = "load"
job.total_runs = 2
job.current_run = 0
p [job.name,job.total_runs,job.current_run]
p job.attempt { raise IOError,"busy" if job.current_run == 1; :recovered }
p job.attempts { job.current_run }

# targets: Bundler::Thor::Base#options= Bundler::SharedHelpers#set_env Bundler::Dsl#git_source Bundler::Dsl#lockfile Bundler::Dsl#path Bundler::SourceList#add_path_source Bundler::Source::Path#root_path Bundler::Dsl#lockfile_path Bundler::Dsl#to_definition Bundler::Dsl#check_primary_source_safety Bundler::SourceList#global_path_source Bundler::SourceList#aggregate_global_source? Bundler::Source::Rubygems#multiple_remotes? Bundler::SourceList#replace_sources! Bundler::SourceList#all_sources Bundler::SourceList#git_sources Bundler::SourceList#plugin_sources Bundler::SourceList#rubygems_sources Bundler::SourceList#non_global_rubygems_sources Bundler::SpecSet#for Bundler::SourceList#get Bundler::Source#include? Bundler::Source::Path#== Bundler::Source::Path#expanded_original_path Bundler::Source::Path#version Bundler::Settings#local_overrides Bundler::Settings#all Bundler::SourceList#cached! Bundler::Source#cached! Bundler::Source::Rubygems#cached! Bundler::Settings#app_cache_path Bundler::SourceList#local! Bundler::Source#local! Bundler::Source::Rubygems#local! Bundler::SpecSet#remove_invalid_platforms! Bundler::Settings#installation_parallelization Bundler::Settings#processor_count Bundler::SourceMap#all_requirements Bundler::SourceMap#direct_requirements Bundler::SourceMap#sources Bundler::SourceList#default_source Bundler::SourceMap#dependencies Bundler::Source#add_dependency_names Bundler::Source#dependency_names Bundler::SourceList#non_default_explicit_sources Bundler::Source::Path#eql? Bundler::Source::Metadata#eql? Bundler::Source#spec_names Bundler::Source::Path#specs Bundler::Source::Path#app_cache_dirname Bundler::Source::Path#path Bundler::Source::Path#local_specs Bundler::SharedHelpers#glob_files_in_dir Bundler::SharedHelpers#chdir Bundler::Index#empty? Bundler::Index#each Bundler::Index#sources Bundler::SourceMap#pinned_spec_names Bundler::Source#unmet_deps Bundler::Index#unmet_dependency_names Bundler::Index#dependency_names Bundler::GemVersionPromoter#pre? Bundler::GemVersionPromoter#pre Bundler::SpecSet#version_for Bundler::Resolver::Base#source_requirements Bundler::Resolver::Base#requirements Bundler::Resolver::Base#packages Bundler::Resolver#setup_solver Bundler::Resolver#name_for_explicit_dependency_source Bundler::Resolver::Package#hash Bundler::Resolver#parse_dependency Bundler::Resolver::Package#name Bundler::Resolver#source_for Bundler::PubGrub::VersionConstraint#range Bundler::Resolver#versions_for Bundler::Resolver#all_versions_for Bundler::Index#search Bundler::Index#local_search Bundler::Resolver::Package#ignores_prereleases? Bundler::Resolver::Package#prefer_local? Bundler::Resolver::Base#base_requirements Bundler::Resolver::Package#platform_specs Bundler::Resolver::Package#platforms Bundler::Resolver::Package#top_level? Bundler::Resolver::SpecGroup#empty? Bundler::Resolver::SpecGroup#merge Bundler::Resolver::SpecGroup#name Bundler::Resolver::SpecGroup#version Bundler::Resolver::SpecGroup#source Bundler::Resolver::SpecGroup#dependencies Bundler::Resolver::SpecGroup#specs Bundler::Resolver::Package#force_ruby_platform? Bundler::Resolver::SpecGroup#== Bundler::GemVersionPromoter#filter_versions Bundler::GemVersionPromoter#strict Bundler::PubGrub::VersionRange#select_versions Bundler::PubGrub::VersionRange#any? Bundler::PubGrub::VersionRange#min Bundler::PubGrub::VersionRange#partition_versions Bundler::PubGrub::VersionRange#include_min? Bundler::Resolver::Candidate#<=> Bundler::Resolver::Candidate#version Bundler::PubGrub::VersionRange#max Bundler::Source::Metadata#specs Bundler::Index.build Bundler::Source::Metadata#== Bundler::PubGrub::VersionRange#include_max? Bundler::Resolver::Candidate#hash Bundler::Resolver#debug? Bundler::Resolver#solve_versions Bundler::PubGrub::VersionConstraint.any Bundler::PubGrub::VersionRange.any Bundler::PubGrub::VersionConstraint#package Bundler::PubGrub::VersionSolver#logger Bundler::PubGrub::Incompatibility#terms Bundler::PubGrub::Term#package Bundler::PubGrub::PartialSolution#relation Bundler::PubGrub::Term#invert Bundler::PubGrub::PartialSolution#derive Bundler::PubGrub::Term#positive? Bundler::Resolver::Package#== Bundler::PubGrub::Term#relation Bundler::PubGrub::Term#negative? Bundler::PubGrub::Term#constraint Bundler::PubGrub::VersionConstraint#allows_any? Bundler::PubGrub::VersionRange#intersects? Bundler::PubGrub::VersionRange#empty? Bundler::PubGrub::VersionRange#strictly_lower? Bundler::PubGrub::VersionRange#strictly_higher? Bundler::PubGrub::VersionConstraint#allows_all? Bundler::PubGrub::VersionRange#allows_all? Bundler::PubGrub::Term#hash Bundler::PubGrub::VersionConstraint#hash Bundler::PubGrub::VersionRange#hash Bundler::PubGrub::VersionRange#include_min Bundler::PubGrub::VersionRange#include_max Bundler::PubGrub::Term#positive Bundler::PubGrub::VersionSolver#work Bundler::PubGrub::PartialSolution#unsatisfied Bundler::PubGrub::VersionSolver#strategy Bundler::Resolver::Strategy#next_package_and_version Bundler::PubGrub::VersionRange#upper_invert Bundler::PubGrub::VersionSolver#source Bundler::Resolver#incompatibilities_for Bundler::PubGrub::VersionConstraint#== Bundler::PubGrub::VersionRange#== Bundler::Resolver::Candidate#== Bundler::Resolver::Package#meta? Bundler::PubGrub::Incompatibility#cause Bundler::Resolver::Root#root? Bundler::Resolver::Package#to_s Bundler::PubGrub::VersionConstraint#constraint_string Bundler::PubGrub::VersionConstraint#any? Bundler::PubGrub::Incompatibility#hash Bundler::PubGrub::PartialSolution#satisfies? Bundler::PubGrub::Term#eql? Bundler::PubGrub::VersionConstraint#eql? Bundler::PubGrub::VersionRange#eql? Bundler::PubGrub::PartialSolution#decide Bundler::PubGrub::PartialSolution#decisions Bundler::PubGrub::Assignment.decision Bundler::PubGrub::VersionConstraint.exact Bundler::PubGrub::Term#intersect Bundler::PubGrub::VersionConstraint#intersect Bundler::PubGrub::VersionRange#intersect Bundler::PubGrub::VersionConstraint#relation Bundler::PubGrub::VersionConstraint#subset? Bundler::Resolver::Candidate#dependencies Bundler::PubGrub::Package.root? Bundler::Resolver::Package#root? Bundler::Resolver::Candidate#to_specs Bundler::Resolver::Root#meta? Bundler::Resolver::SpecGroup#to_specs Bundler::LazySpecification#dependencies= Bundler::LazySpecification#required_ruby_version= Bundler::LazySpecification#required_rubygems_version= Bundler::LazySpecification#force_ruby_platform= Bundler::LazySpecification#most_specific_locked_platform= Bundler::Resolver::Base#locked_specs Bundler::SpecSet#specs_with_additional_variants_from Bundler::LazySpecification#hash Bundler::LazySpecification#full_name Bundler::LazySpecification#platform Bundler::LazySpecification#dependencies Bundler::Resolver#cooldown_skipped Bundler::SpecSet#add_extra_platforms! Bundler::LazySpecification#version Bundler::SpecSet#valid? Bundler::SpecSet#validate_deps Bundler::LazySpecification#== Bundler::Materialization#complete? Bundler::Materialization#specs Bundler::Materialization#dependencies Bundler::Materialization#materialized_spec Bundler::LazySpecification#missing? Bundler::LazySpecification#materialization Bundler::LazySpecification#runtime_dependencies Bundler::Definition.no_lock Bundler::SourceList#lock_sources Bundler::SourceList#lock_other_sources Bundler::Source::Path#identifier Bundler::SourceList#lock_rubygems_sources Bundler::Source::Rubygems#identifier Bundler::Source::Rubygems#remotes Bundler::Source::Path#to_lock Bundler::Source::Path#root Bundler::Source#can_lock? Bundler::LazySpecification#to_lock Bundler::Source::Rubygems#to_lock Bundler::Source::Rubygems#can_lock? Bundler::Source#checksum_store Bundler::Source::Metadata#checksum_store Bundler::CLI::Common.output_post_install_messages Bundler::CLI::Common.print_post_install_message Bundler::CLI::Common.output_cooldown_skipped_summary Bundler::CLI::Common.output_fund_metadata_summary Bundler::SpecSet#materialize Bundler::LazySpecification#materialized_for_installation Bundler::LazySpecification#materialize_for_installation Bundler::LazySpecification#incomplete? Bundler::SpecSet#missing_specs Bundler::Materialization#completely_missing_specs Bundler::SpecSet#partially_missing_specs Bundler::Materialization#partially_missing_specs Bundler::SpecSet#incomplete_specs Bundler::Materialization#incomplete_specs Bundler::SpecSet#insecurely_materialized_specs Bundler::SpecSet#[]= Bundler::SpecSet#delete_by_name Bundler::Settings::Validator.validate! Bundler::CLI::Common.output_without_groups_message Bundler::CLI::Common.without_groups_message Bundler::CLI::Common.verbalize_groups Bundler::CLI::Common.select_spec Bundler::CLI::Common.default_gem_spec Bundler::CLI::Common.ask_for_spec_from Bundler::CLI::Common.gem_not_found_message Bundler::CLI::Common.clean_after_install? Bundler::CLI::Common.word_list Bundler::SharedHelpers#relative_lockfile_path Bundler::SharedHelpers#relative_path_to Bundler::Source::Path.from_lock Bundler::Source::Rubygems.from_lock Bundler::CLI::Common.ensure_all_gems_in_lockfile! Bundler::CLI::Common.configure_gem_version_promoter Bundler::GemVersionPromoter#strict= Bundler::GemVersionPromoter#pre= Bundler::CLI::Common.validate_cooldown! Bundler::CLI#check Bundler::CLI::Check#run Bundler::CLI::Check#options Bundler::Definition#resolve_remotely! Bundler::Definition#remotely! Bundler::SourceList#remote! Bundler::Source#remote! Bundler::Source::Rubygems#remote! Bundler::SourceList#local_only! Bundler::Source#local_only! Bundler::SpecSet#missing_specs_for Bundler::CLI#list Bundler::CLI::List#run Bundler::Runtime#specs Bundler::CLI#info Bundler::CLI::Info#run Bundler::Runtime#lock Bundler::CLI::Info#gem_name Bundler::CLI#show Bundler::CLI::Show#run Bundler::CLI::Show#gem_name Bundler::CLI#platform Bundler::CLI::Platform#run Bundler::CLI::Platform#options Bundler::CLI#fund Bundler::CLI::Fund#run Bundler::CLI::Fund#options Bundler::CLI#licenses Bundler::Runtime#dependencies Bundler::Runtime#current_dependencies Bundler::Runtime#requested_specs Bundler::Runtime#gems Bundler::CLI::Config#set Bundler::CLI::Config::Base#validate_scope! Bundler::CLI::Config::Base#options Bundler::CLI::Config::Base#run Bundler::CLI::Config::Base#name Bundler::CLI::Config::Base#value Bundler::CLI::Config::Base#message Bundler::CLI::Config::Base#scope Bundler::CLI::Config::Base#new_value Bundler::CLI::Config#list Bundler::CLI::Config::Base#warn_unused_scope Bundler::CLI::Config::Base#explicit_scope? Bundler::CLI::Config::Base#confirm_all Bundler::CLI::Config::Base#show_pretty_values_for Bundler::CLI::Config::Base#thor Bundler::Thor::Shell::Basic#padding= Bundler::CLI::Config#get Bundler::CLI::Config::Base#confirm Bundler::CLI::Config#base Bundler::CLI::Config#unset Bundler::CLI::Plugin#list Bundler::FriendlyErrors.disable! Bundler::FriendlyErrors.disabled? Bundler::FriendlyErrors.enable! Bundler::FriendlyErrors.log_error Bundler::FriendlyErrors.exit_status Bundler::FriendlyErrors.exception_message Bundler::FriendlyErrors.serialized_exception_for Bundler::FriendlyErrors.issues_url Bundler::FriendlyErrors.new_issue_url Bundler.with_friendly_errors Bundler::Env.environment Bundler::Env.report Bundler::FriendlyErrors.request_issue_report_for Bundler::Thor::Shell::Basic#set_color Bundler::CLI#env Bundler::Env.write
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/config"
require "bundler/cli/plugin"
require "bundler/friendly_errors"
require "stringio"
ENV["THOR_COLUMNS"] = "80"
File.write("Gemfile",'gem "example", path: "."')
File.write("example.gemspec", <<~SPEC)
Gem::Specification.new do |s|
  s.name = "example"
  s.version = "1.0"
  s.authors = ["Test"]
  s.summary = "Local fixture"
  s.license = "MIT"
end
SPEC
cli = Bundler::CLI
def Bundler.which(name)
  nil
end
def Bundler.git_present?
  false
end
c = cli.new([],{},current_command: cli.all_commands.fetch("check"))
Bundler.ui = Bundler::UI::Silent.new
d = Bundler.definition
d.setup_domain!(local: true)
d.resolve_with_cache!
d.lock
common = cli::Common
common.output_post_install_messages("example"=>"Ready")
common.output_cooldown_skipped_summary(d)
common.output_fund_metadata_summary
Bundler.settings.temporary(without: "dev:test") do
  common.output_without_groups_message(:install)
  p common.without_groups_message(:update)
end
pick = common.select_spec("example")
p [pick.name,common.default_gem_spec("missing-example"),common.ask_for_spec_from([pick]),common.gem_not_found_message("EXAMPLE",["example"]),common.clean_after_install?,common.word_list(["one","two","three"])]
common.ensure_all_gems_in_lockfile!(["example"],Bundler::LockfileParser.new(d.to_lock))
p common.configure_gem_version_promoter(d,{"minor"=>true,strict: true,pre: false}).level
common.validate_cooldown!(3)
c.check
c.options = c.options.merge("only-group"=>[], "without-group"=>[])
c.list
c.info("example")
c.show("example")
c.platform
c.fund
c.licenses
p [Bundler.load.dependencies.map(&:name),Bundler.load.current_dependencies.map(&:name),Bundler.load.requested_specs.map(&:name).sort,Bundler.load.gems.map(&:name).sort]
config = cli::Config.new
config.set("jobs","2")
config.list
config.get("jobs")
config.base("jobs")
base = cli::Config::Base.new({local: true},"jobs",["3"],config)
p [base.explicit_scope?,base.name,base.value,base.new_value,base.scope,base.thor == config,base.options,base.message.class.name]
config.options = config.options.dup
config.unset("jobs")
cli::Plugin.new.list
friendly = Bundler::FriendlyErrors
friendly.disable!
p friendly.disabled?
friendly.enable!
e = Bundler::InvalidOption.new("Bad option")
e.set_backtrace(["fixture:1"])
friendly.log_error(e)
p [friendly.exit_status(e),friendly.exception_message(e),friendly.serialized_exception_for(e),friendly.issues_url(e).include?("Bad"),friendly.new_issue_url.include?("issues/new")]
p Bundler.with_friendly_errors { "completed" }
env = Bundler::Env
p [env.environment.first.first,env.report.include?("Environment")]
Bundler.ui = Bundler::UI::Shell.new("no-color"=>true)
stderr = $stderr
$stderr = StringIO.new
friendly.request_issue_report_for(e)
report = $stderr.string
$stderr = stderr
p report.include?("Bad option")
output = $stdout
$stdout = StringIO.new
c.env
result = $stdout.string
$stdout = output
p result.include?("Gemfile")

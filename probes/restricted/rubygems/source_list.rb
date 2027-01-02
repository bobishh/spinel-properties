# targets: Gem::Commands::StaleCommand#execute Gem::Commands::SourcesCommand#add_source Gem::Commands::SourcesCommand#append_source Gem::Commands::SourcesCommand#prepend_source Gem::Commands::SourcesCommand#update Gem::Commands::SourcesCommand#remove_source Gem::Commands::SourcesCommand#remove_cache_file Gem::Commands::SourcesCommand#clear_all
ENV["GEM_SPEC_CACHE"] = File.expand_path("cache")
require "rubygems"
require "rubygems/command_manager"
require "rubygems/remote_fetcher"
require "fileutils"
require "stringio"
require "zlib"
root = File.expand_path("fixture")
Gem.configuration = Gem::ConfigFile.new(["--config-file", File.expand_path("fixture.gemrc")])
def Gem.default_specifications_dir
  File.expand_path("fixture/specifications/default")
end
Gem.use_paths(root, [root])
Gem::Specification.reset
Gem.sources = []
messages = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, messages, StringIO.new, false)
FileUtils.mkdir_p("fixture/specifications")
FileUtils.mkdir_p("fixture/gems/paper-1/lib")
File.write("fixture/specifications/paper-1.gemspec", 'Gem::Specification.new("paper", "1")')
File.write("fixture/gems/paper-1/lib/paper.rb", "")
Gem::Specification.reset
commands = Gem::CommandManager.instance
commands[:stale].execute
p messages.string.include?("paper-1 at")
command = commands[:sources]
command.handle_options([])
sources = ["first", "second"].map do |repo|
  Dir.mkdir(repo)
  ["specs", "latest_specs"].each do |kind|
    File.binwrite("#{repo}/#{kind}.#{Gem.marshal_version}.gz", Zlib.gzip(Marshal.dump([])))
  end
  Gem::URI::File.build(path: File.expand_path(repo) + "/").to_s
end
command.add_source(sources.first)
command.append_source(sources.last)
command.prepend_source(sources.last)
p Gem.sources.to_a.map { |s| File.basename(s) }
command.update
p messages.string.include?("successfully updated")
Gem.configuration = Gem::ConfigFile.new(["--config-file", File.expand_path("fixture.gemrc")])
command.remove_source(sources.first)
p Gem.sources.to_a.map { |s| File.basename(s) }
command.remove_cache_file("example", "first")
raise unless Gem.spec_cache_dir == File.expand_path("cache")
command.clear_all
p File.exist?("first"), File.exist?("cache"), File.file?("fixture.gemrc")

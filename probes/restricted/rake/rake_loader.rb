# targets: Rake::MakefileLoader#load Rake::Cleaner.cleanup Rake::Cleaner.cleanup_files Bundler::Thor::RakeCompat.included Bundler::Thor::RakeCompat.rake_classes
require "rubygems"
require "rake"
require "rake/loaders/makefile"
require "rake/clean"
File.write("dependencies.mf","sample.o: sample.c common.h\n")
Rake::MakefileLoader.new.load("dependencies.mf")
p Rake::Task["sample.o"].prerequisites
File.write("old.tmp","sample")
File.write("extra.tmp","sample")
Rake::Cleaner.cleanup("old.tmp")
Rake::Cleaner.cleanup_files(["extra.tmp"])
p Dir.glob("*.tmp")
require "bundler"
require "bundler/vendored_thor"
require "bundler/vendor/thor/lib/thor/rake_compat"
class RakeTasks < Bundler::Thor
  include Bundler::Thor::RakeCompat
end
p Bundler::Thor::RakeCompat.rake_classes.map(&:name)

# targets: Gem::OptionParser::AC#ac_arg_enable Gem::OptionParser::AC#ac_arg_disable Gem::OptionParser::AC#ac_arg_with Gem::OptionParser#define_by_keywords Gem::OptionParser.each_const Gem::OptionParser.search_const Gem::OptionParser.show_version Gem::CIDetector.ci? Gem::CIDetector.ci_strings
require "rubygems"
require "rubygems/vendor/optparse/lib/optparse/ac"
require "rubygems/vendor/optparse/lib/optparse/kwargs"
require "rubygems/vendor/optparse/lib/optparse/version"
require "rubygems/ci_detector"
op = Gem::OptionParser
ac = op::AC.new
ac.ac_arg_enable("logging","log") { |v| p v }
ac.ac_arg_disable("debug","debug") { |v| p v }
ac.ac_arg_with("mode","choose") { |v| p v }
p ac.parse(["--enable-logging","--disable-debug","--with-mode=test"])
options = {}
ac.define_by_keywords(options,lambda { |level:| level },level:[Integer])
ac.parse(["--level=2"])
p options
module FixtureLibrary
  VERSION = "1.0"
end
p op.each_const("VERSION",FixtureLibrary)
op.search_const(FixtureLibrary,/VERSION/) { |klass,key,val| p klass.name,key,val }
ARGV.extend(op::Arguable)
ARGV.options.program_name = "fixture"
p op.show_version("FixtureLibrary")
ENV["CI"] = "true"
ENV["CI_NAME"] = "Example"
p Gem::CIDetector.ci?,Gem::CIDetector.ci_strings

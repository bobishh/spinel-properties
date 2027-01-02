# targets: OptionParser.each_const OptionParser.search_const OptionParser.show_version
require "rubygems"
require "optparse"
require "optparse/version"
module LocalFeature
  VERSION = [2, 5, 1]
  module Child
    VERSION = "0.3"
  end
end
ARGV.options.program_name = "local-test"
p [:shown, OptionParser.show_version("LocalFeature"), OptionParser.show_version("AbsentPackage")]
p [:constant, OptionParser.each_const("child", LocalFeature).map(&:name)]
versions = []
OptionParser.search_const(LocalFeature, /VERSION/) { |owner, key, version| versions << [owner.name, key, version] }
p [:versions, versions.sort]

# targets: Gem::Ext::Builder.run Gem::Ext::RakeBuilder.build Gem::Ext::ExtConfBuilder.build Gem::Ext::ConfigureBuilder.build Gem::Ext::Builder.make Gem::Ext::CmakeBuilder#configure Gem::Ext::CmakeBuilder#compile Gem::Ext::CmakeBuilder#build Gem::Ext::CargoBuilder#cargo_command Gem::Ext::CargoBuilder#build
require "rubygems"
require "rubygems/ext"
require "rubygems/command"
require "open3"
require "stringio"
require "fileutils"
class FixtureStatus
  def success?
    true
  end
end
class FixtureWait
  def value
    FixtureStatus.new
  end
end
module Open3
  def self.popen2e(env, *command, chdir:)
    yield StringIO.new, StringIO.new("sample output\n"), FixtureWait.new
  end
  def self.capture2e(*command, chdir:)
    ['{"packages":[]}', FixtureStatus.new]
  end
end
commands = []
Gem::Ext::Builder.run(["example", "--test"], commands)
p commands.last
ENV["rake"] = "example-rake"
p Gem::Ext::RakeBuilder.build("Rakefile", "stage", []).last
p Gem::Ext::ExtConfBuilder.build("extconf.rb", "stage", []).last
File.write("Makefile", "")
p Gem::Ext::ConfigureBuilder.build("configure", "stage", []).last
results = []
Gem::Ext::Builder.make("stage", results)
p results.grep(/sample output/).size
cmake = Gem::Ext::CmakeBuilder.new
cmake.runner = lambda { |cmd, log, stage, dir| log << [stage, cmd] }
results = []
cmake.configure("example", "build", "stage", [], results)
cmake.compile("example", "build", [], results)
p cmake.build("CMakeLists.txt", "stage", results, ["--preset=example"]).map(&:first)
p results.first.last.include?("-DCMAKE_LIBRARY_OUTPUT_DIRECTORY=stage")
cargo = Gem::Ext::CargoBuilder.new
p cargo.cargo_command("Cargo.toml", "stage", ["--example"], "sample").include?("--example") # outcome success
begin
  cargo.build("Cargo.toml", "stage", []) # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message.include?("failed to determine cargo package name")
end

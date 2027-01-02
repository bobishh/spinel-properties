# targets: RBS::Environment.from_loader
require "rbs"
require "tmpdir"
Dir.mktmpdir("signature-") do |dir|
  dir = Pathname(dir)
  path = dir + "demo.rbs"
  path.write("class Example\n def read: () -> bool\nend\n")
  loader = RBS::EnvironmentLoader.new(core_root: nil,repository: RBS::Repository.new(no_stdlib: true))
  loader.add(path: dir)
  env = RBS::Environment.from_loader(loader)
  p [:loaded,env.class_decls.keys.map(&:to_s)]
  path.write("class Broken\n")
  begin
    RBS::Environment.from_loader(loader)
  rescue RBS::ParsingError => error
    p [:invalid,error.class,error.location.start_line]
  end
end

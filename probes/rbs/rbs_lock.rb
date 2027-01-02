# targets: RBS::Collection::Config::LockfileGenerator#config RBS::Collection::Config::LockfileGenerator#definition RBS::Collection::Config::LockfileGenerator#gem_hash RBS::Collection::Config::LockfileGenerator#gem_entries RBS::Collection::Config::LockfileGenerator#existing_lockfile RBS::Collection::Config::LockfileGenerator#generate RBS::Collection::Config::LockfileGenerator#lockfile RBS::Collection::Config::LockfileGenerator.generate RBS::Collection::Config.generate_lockfile RBS::Collection::Config::LockfileGenerator::GemfileLockMismatchError#message
require "rbs"
require "tmpdir"
require "bundler"
require "yaml"
cfg = RBS::Collection::Config
generator = cfg::LockfileGenerator
Dir.mktmpdir("lock-") do |dir|
  Dir.chdir(dir) do
    path = Pathname.pwd
    gemfile = path + "Gemfile"
    lockfile = path + "Gemfile.lock"
    gemfile.write("")
    lockfile.write("GEM\n  specs:\n\nPLATFORMS\n  ruby\n\nDEPENDENCIES\n")
    config = path + "rbs_collection.yaml"
    config.write("path: cache\nsources: []\ngems: []\n")
    definition = Bundler::Definition.build(gemfile,lockfile,nil)
    settings = cfg.from_path(config)
    gen = generator.new(config: settings,definition: definition,with_lockfile: false)
    p [:setup,gen.config.config_path.basename.to_s,gen.definition.class,gen.gem_hash.keys,gen.gem_entries.keys,gen.existing_lockfile]
    gen.generate
    p [:lock,gen.lockfile.to_lockfile]
    p [:regenerate,generator.generate(config: settings,definition: definition).to_lockfile]
    p [:config,cfg.generate_lockfile(config_path: config,definition: definition).last.gems.size]
    err = generator::GemfileLockMismatchError.new(expected: "expected.lock",actual: "changed.lock")
    p [:mismatch,err.message]
  end
end

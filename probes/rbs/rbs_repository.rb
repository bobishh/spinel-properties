# targets: RBS::Repository#add RBS::Repository#dirs RBS::Repository#gems RBS::Repository#lookup RBS::Repository#lookup_path RBS::Repository::GemRBS#load! RBS::Repository::GemRBS#name RBS::Repository::GemRBS#paths RBS::Repository::GemRBS#empty? RBS::Repository::GemRBS#versions RBS::Repository::GemRBS#version_names RBS::Repository::GemRBS#oldest_version RBS::Repository::VersionPath#path RBS::Repository::GemRBS#latest_version RBS::Repository.find_best_version RBS::Repository::GemRBS#find_best_version RBS::Repository::VersionPath#version RBS::Repository::VersionPath#gem RBS::Repository::VersionPath.[] RBS::Repository::VersionPath.members RBS::Repository::VersionPath.keyword_init? RBS::Repository::VersionPath.inspect RBS::Repository::VersionPath.new RBS::Repository::VersionPath#gem= RBS::Repository::VersionPath#version= RBS::Repository::VersionPath#path= RBS::Repository.default RBS::EnvironmentLoader#add RBS::EnvironmentLoader#resolve_dependencies RBS::EnvironmentLoader#core_root RBS::EnvironmentLoader#repository RBS::EnvironmentLoader#dirs RBS::EnvironmentLoader#libs RBS::EnvironmentLoader#has_library? RBS::EnvironmentLoader.gem_sig_path RBS::EnvironmentLoader#each_dir RBS::EnvironmentLoader#each_signature RBS::EnvironmentLoader#load RBS::Vendorer#ensure_dir RBS::Vendorer#vendor_dir RBS::Vendorer#loader RBS::Vendorer#copy! RBS::FileFinder.each_file RBS::Vendorer#clean!
require "rbs"
require "tmpdir"
Dir.mktmpdir("repo-") do |dir|
  Dir.chdir(dir) do
    versions = %w[1.0 2.0 3.0.pre invalid]
    versions.each do |v|
      path = Pathname("repo/fixture_demo/#{v}")
      path.mkpath
      (path+"demo.rbs").write("class Demo\nend\n")
    end
    repo = RBS::Repository.new(no_stdlib: true)
    repo.add(Pathname("repo"))
    p [:lookup, repo.dirs.map(&:to_s),repo.gems.keys,repo.lookup("fixture_demo","1.5").to_s,repo.lookup("missing",nil)]
    gem, latest = repo.lookup_path("fixture_demo",nil)
    gem.load!
    p [:gem,gem.name,gem.paths.map(&:to_s),gem.empty?,gem.versions.size,gem.version_names.map(&:to_s)]
    p [:bounds,gem.oldest_version.path.to_s,gem.latest_version.path.to_s]
    ["0.9","1.2","2.0","3.0"].each do |version|
      key = Gem::Version.new(version)
      chosen = RBS::Repository.find_best_version(key,gem.version_names)
      p [:best,version,chosen.to_s,gem.find_best_version(key).version.to_s]
    end
    type = RBS::Repository::VersionPath
    entry = type[gem: latest.gem,version: latest.version,path: latest.path]
    p [:entry,type.members,type.keyword_init?,type.inspect,entry==latest]
    blank = type.new
    blank.gem = gem
    blank.version = latest.version
    blank.path = latest.path
    p [:filled,blank==entry, RBS::Repository.default.gems.key?("logger")]
    loader = RBS::EnvironmentLoader.new(core_root: nil,repository: repo)
    loader.add(library: "fixture_demo",version: "1.5")
    loader.resolve_dependencies(library: "fixture_demo",version: "1.5")
    p [:loader,loader.core_root,loader.repository.equal?(repo),loader.dirs.size,loader.libs.map(&:name)]
    p [:present,loader.has_library?(library: "fixture_demo",version: nil),RBS::EnvironmentLoader.gem_sig_path("fixture_demo",nil)]
    loader.each_dir { |lib,path| p [:dir,lib.name,path.to_s] }
    loader.each_signature { |lib,path,buffer,decls,dirs| p [:signature,lib.name,path.basename.to_s,buffer.content,decls.map{|d| d.name.to_s},dirs.size] }
    env = RBS::Environment.new
    p [:loaded,loader.load(env: env).size,env.class_decls.keys.map(&:to_s)]
    vendor = RBS::Vendorer.new(vendor_dir: Pathname("vendor"),loader: loader)
    vendor.ensure_dir { p [:vendor,vendor.vendor_dir.directory?,vendor.loader.equal?(loader)] }
    vendor.copy!
    RBS::FileFinder.each_file(vendor.vendor_dir,skip_hidden: true) { |file| p [:copied,file.to_s,file.read] }
    begin
      vendor.clean!
    rescue NoMethodError => error
      p [:cleanup,error.class,error.name]
    end
    p [:clean,vendor.vendor_dir.exist?]
  end
end

# targets: RBS::Collection::Config.from_path RBS::Collection::Config.find_config_path RBS::Collection::Config#config_path RBS::Collection::Config#data RBS::Collection::Config#gems RBS::Collection::Config#gem RBS::Collection::Config#repo_path RBS::Collection::Config#repo_path_data RBS::Collection::Config#sources RBS::Collection::Sources.from_config_entry RBS::Collection::Sources::Local#full_path RBS::Collection::Sources::Local#path RBS::Collection::Sources::Local#versions RBS::Collection::Sources::Local#has? RBS::Collection::Sources::Local#to_lockfile RBS::Collection::Sources::Local#manifest_of RBS::Collection::Sources::Base#dependencies_of RBS::Collection::Config.to_lockfile_path RBS::Collection::Config::Lockfile.from_lockfile RBS::Collection::Config::Lockfile#to_lockfile RBS::Collection::Config::Lockfile#lockfile_path RBS::Collection::Config::Lockfile#lockfile_dir RBS::Collection::Config::Lockfile#path RBS::Collection::Config::Lockfile#fullpath RBS::Collection::Config::Lockfile#gemfile_lock_path RBS::Collection::Config::Lockfile#gemfile_lock_fullpath RBS::Collection::Config::Lockfile#sources RBS::Collection::Config::Lockfile#gems RBS::Collection::Config::Lockfile#library_data RBS::Collection::Config::Lockfile#check_rbs_availability! RBS::Collection::Installer#install_from_lockfile RBS::Collection::Installer#stdout RBS::Collection::Installer#lockfile RBS::Collection::Sources::Local#install RBS::EnvironmentLoader#add_collection RBS::Collection::Cleaner#lock RBS::Collection::Cleaner#needed? RBS::Collection::Cleaner#clean
require "rbs"
require "tmpdir"
require "stringio"
require "yaml"
c = RBS::Collection
Dir.mktmpdir("config-") do |dir|
  Dir.chdir(dir) do
    path = Pathname.pwd + "rbs_collection.yaml"
    source = {"type"=>"local","path"=>"repo"}
    gem = {"name"=>"fixture","version"=>"1.0","source"=>source}
    data = {"path"=>"cache","sources"=>[source.dup],"gems"=>[gem],"gemfile_lock_path"=>"Gemfile.lock"}
    path.write(YAML.dump(data))
    cfg = c::Config.from_path(path)
    p [:file,c::Config.find_config_path == cfg.config_path,cfg.data.keys,cfg.gems.size,cfg.gem("fixture"),cfg.gem("absent")]
    p [:location,cfg.repo_path.basename.to_s,cfg.repo_path_data.to_s,cfg.sources.map(&:class)]
    local = c::Sources.from_config_entry(source,base_directory: path.dirname)
    root = local.full_path.join("fixture","1.0")
    root.mkpath
    (root+"manifest.yaml").write("dependencies:\n  - name: helper\n")
    (root+"demo.rbs").write("class Demo\nend\n")
    p [:source,local.path.to_s,local.versions("fixture"),local.has?("fixture",nil),local.has?("fixture","2.0"),local.to_lockfile]
    p [:manifest,local.manifest_of("fixture","1.0"),local.dependencies_of("fixture","1.0")]
    lockpath = c::Config.to_lockfile_path(path)
    lock = c::Config::Lockfile.from_lockfile(lockfile_path: lockpath,data: data)
    lockpath.write(YAML.dump(lock.to_lockfile))
    p [:lock,lock.lockfile_path.basename.to_s,lock.lockfile_dir==path.dirname,lock.path.to_s,lock.fullpath==cfg.repo_path]
    p [:gemfile,lock.gemfile_lock_path.to_s,lock.gemfile_lock_fullpath.basename.to_s,lock.sources.class,lock.library_data(lock.gems.fetch("fixture"))]
    begin
      lock.check_rbs_availability!
    rescue c::Config::CollectionNotAvailable => error
      p [:missing,error.class]
    end
    output = StringIO.new
    installer = c::Installer.new(lockfile_path: lockpath,stdout: output)
    installer.install_from_lockfile
    p [:installed,installer.stdout.equal?(output),installer.lockfile.gems.keys,output.string.include?("fixture")]
    local.install(dest: lock.fullpath,name: "fixture",version: "1.0",stdout: output)
    p [:available,lock.check_rbs_availability!.class,output.string.include?("Using")]
    loader = RBS::EnvironmentLoader.new(core_root: nil,repository: RBS::Repository.new(no_stdlib: true))
    loader.add_collection(lock)
    p [:attached,loader.libs.map(&:name)]
    unused = lock.fullpath.join("fixture","0.5")
    unused.mkpath
    cleaner = c::Cleaner.new(lockfile_path: lockpath)
    p [:needed,cleaner.lock.gems.size,cleaner.needed?("fixture","1.0"),cleaner.needed?("fixture","0.5")]
    cleaner.clean
    p [:pruned,unused.exist?,lock.fullpath.join("fixture","1.0").symlink?]
  end
end

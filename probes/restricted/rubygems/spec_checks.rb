# targets: Gem::Installer.for_spec Gem::Installer#process_options Gem::Installer#options Gem::Installer#build_root Gem::Installer#gem_home Gem::Installer#bin_dir Gem::Installer#gem_dir Gem::Installer#dir Gem::Installer#spec Gem::Installer#package Gem::Installer::FakePackage#spec= Gem::Installer::FakePackage#dir_mode= Gem::Installer::FakePackage#prog_mode= Gem::Installer::FakePackage#data_mode= Gem::Installer::FakePackage#spec Gem::Installer::FakePackage#dir_mode Gem::Installer::FakePackage#prog_mode Gem::Installer::FakePackage#data_mode Gem::Installer::FakePackage#copy_to Gem::Installer::FakePackage#extract_files Gem::Installer#verify_gem_home Gem::Installer#verify_spec Gem::Installer#ensure_loadable_spec Gem::Installer#ensure_dependencies_met Gem::Installer#pre_install_checks Gem::Installer#installed_specs Gem::Installer#spec_file Gem::Installer#default_spec_dir Gem::Installer#default_spec_file Gem::Installer#installation_satisfies_dependency? Gem::Installer#ensure_dependency Gem::Installer#run_pre_install_hooks Gem::Installer#run_post_build_hooks Gem::Installer#run_post_install_hooks Gem::Installer#build_extensions Gem::Installer#generate_bin Gem::Installer#generate_plugins Gem::InstallerUninstallerUtils#regenerate_plugins_for Gem::InstallerUninstallerUtils#remove_plugins_for Gem::Installer#check_executable_overwrite Gem::Installer#check_that_user_bin_dir_is_in_path Gem::Installer#ensure_writable_dir Gem::Installer#extract_files Gem::Installer#extract_bin Gem::Installer#write_cache_file Gem::Installer#write_build_info_file Gem::Installer#write_spec Gem::Installer#write_default_spec Gem::Installer.exec_format Gem::Installer.exec_format= Gem::Installer#formatted_program_filename Gem::Installer.at Gem::Installer#gem Gem::Installer#install
require "rubygems"
require "rubygems/installer"
require "stringio"
messages = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, StringIO.new, messages, false)
root = File.expand_path("fixture")
Gem.use_paths(root, [root])
spec = Gem::Specification.new("paper", "1")
spec.files = ["lib/paper.rb"]
options = { install_dir: root, only_install_dir: true, build_jobs: 1, build_args: ["--example"], format_executable: true }
installer = Gem::Installer.for_spec(spec, options)
installer.process_options
p installer.options[:force], installer.build_root, installer.gem_home == root, installer.bin_dir == File.join(root, "bin")
p installer.gem_dir == installer.dir, File.basename(installer.gem_dir), installer.spec.full_name
pkg = installer.package
pkg.spec = spec
pkg.dir_mode = 0755
pkg.prog_mode = 0750
pkg.data_mode = 0640
p pkg.spec == spec, pkg.dir_mode, pkg.prog_mode, pkg.data_mode
p pkg.copy_to("unused")
pkg.extract_files("example")
p File.file?("example/lib/paper.rb")
installer.verify_gem_home
installer.verify_spec
p installer.ensure_loadable_spec.full_name, installer.ensure_dependencies_met, installer.pre_install_checks
p installer.installed_specs.empty?, File.basename(installer.spec_file), File.basename(installer.default_spec_dir), File.basename(installer.default_spec_file)
missing = Gem::Dependency.new("missing-paper", "~> 2")
p installer.installation_satisfies_dependency?(missing)
begin
  installer.ensure_dependency(spec, missing) # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message
end
installer.run_pre_install_hooks
installer.run_post_build_hooks
installer.run_post_install_hooks
installer.build_extensions
installer.generate_bin
installer.generate_plugins
installer.regenerate_plugins_for(spec, "example")
installer.remove_plugins_for(spec, "example")
p installer.check_executable_overwrite("absent")
installer.check_that_user_bin_dir_is_in_path(["paper"])
p messages.string.include?("paper")
installer.ensure_writable_dir("example/bin")
installer.extract_files
installer.extract_bin
p File.file?(File.join(installer.dir, "lib/paper.rb"))
installer.write_cache_file
installer.write_build_info_file
p File.read("fixture/build_info/paper-1.info")
installer.write_spec
installer.write_default_spec
p File.read(installer.spec_file).include?("paper"), File.read(installer.default_spec_file).include?("lib/paper.rb")
p Gem::Installer.exec_format.include?("%s")
Gem::Installer.exec_format = "example-%s"
p installer.formatted_program_filename("paper")
File.write("example.gem", "")
archive = Gem::Installer.at("example.gem", options)
p archive.gem
spec.name = "invalid name"
begin
  installer.install # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message.include?("invalid name")
end

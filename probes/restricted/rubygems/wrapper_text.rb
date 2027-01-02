# targets: Gem::Installer#shebang Gem::Installer#app_script_text Gem::Installer#gemdeps_load Gem::Installer#explicit_version_requirement Gem::Installer#windows_stub_script Gem::Installer#generate_windows_script Gem::Installer#generate_bin_script Gem::Installer#generate_bin_symlink
require "rubygems"
require "rubygems/installer"
spec = Gem::Specification.new("paper", "1")
installer = Gem::Installer.for_spec(spec, install_dir: File.expand_path("fixture"))
FileUtils.mkdir_p(File.join(installer.gem_dir, "bin"))
File.write(File.join(installer.gem_dir, "bin", "paper"), "#!/usr/bin/env ruby -w\n")
Dir.mkdir("wrappers")
Dir.mkdir("links")
p installer.shebang("paper").include?("-w")
p installer.app_script_text("paper").include?("activate_bin_path")
p installer.gemdeps_load("bundler"), installer.gemdeps_load("paper").include?("use_gemdeps")
p installer.explicit_version_requirement("bundler").include?("BUNDLER_VERSION")
p installer.windows_stub_script("wrappers", "paper").include?("ECHO")
installer.generate_windows_script("paper", "wrappers")
p File.exist?("wrappers/paper.bat")
installer.generate_bin_script("paper", "wrappers")
installer.generate_bin_symlink("paper", "links")
p File.read("wrappers/paper").include?("paper"), File.symlink?("links/paper")

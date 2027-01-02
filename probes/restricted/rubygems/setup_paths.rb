# targets: Gem::Commands::SetupCommand#execute Gem::Commands::SetupCommand::MakeDirs#mkdir_p Gem::Commands::SetupCommand#make_destination_dirs Gem::Commands::SetupCommand#shebang Gem::Commands::SetupCommand#show_release_notes Gem::Commands::SetupCommand#install_default_bundler_gem Gem::Commands::SetupCommand#install_executables Gem::Commands::SetupCommand#install_lib Gem::Commands::SetupCommand#remove_old_bin_files Gem::Commands::SetupCommand#remove_old_lib_files Gem::Commands::SetupCommand#remove_old_man_files Gem::Commands::SetupCommand#uninstall_old_gemcutter Gem::Commands::SetupCommand#regenerate_binstubs Gem::Commands::SetupCommand#regenerate_plugins Gem::Commands::SetupCommand#install_rdoc
require "rubygems"
require "rubygems/commands/setup_command"
require "fileutils"
require "stringio"
IO::NULL = File.expand_path("quiet.log")
root = File.expand_path("fixture")
FileUtils.mkdir_p(root)
def Gem.default_specifications_dir
  File.expand_path("fixture/specifications/default")
end
Gem.use_paths(root, [root])
Gem::Specification.reset
messages = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, messages, StringIO.new, false)
setup = Gem::Commands::SetupCommand.new
setup.handle_options(["--prefix", root, "--no-document", "--previous-version=2.0"])
begin
  setup.execute # outcome Errno::ENOENT
rescue Errno::ENOENT => error
  p error.message.include?("lib")
end
setup.mkdir_p("sample")
p File.directory?("sample")
lib, bin = setup.make_destination_dirs
raise unless lib == File.join(root, "lib") && bin == File.join(root, "bin")
p setup.shebang.start_with?("#!")
setup.show_release_notes
p messages.string.include?("since 2.0")
begin
  setup.install_default_bundler_gem(bin) # outcome Errno::ENOENT
rescue Errno::ENOENT => error
  p error.message.include?("bundler")
end
begin
  setup.install_executables(bin) # outcome Errno::ENOENT
rescue Errno::ENOENT => error
  p error.message.include?("exe")
end
FileUtils.mkdir_p(["lib/rubygems", "bundler/lib/bundler", "fixture/lib/rubygems", "fixture/lib/bundler", "fixture/man/man1"])
setup.install_lib(lib)
File.write("fixture/lib/rubygems/obsolete.rb", "")
File.write("fixture/man/man1/bundle.1", "")
File.write("fixture/bin/gemlock", "")
setup.remove_old_bin_files(bin)
setup.remove_old_lib_files(lib)
setup.remove_old_man_files("fixture/man")
p File.read("fixture/bin/gemlock").include?("deprecated"), File.exist?("fixture/lib/rubygems/obsolete.rb"), File.exist?("fixture/man/man1/bundle.1")
p setup.uninstall_old_gemcutter
begin
  setup.regenerate_binstubs(bin) # outcome Gem::Exception
rescue Gem::Exception => error
  p error.message.include?("Failed to find gems")
end
begin
  setup.regenerate_plugins(bin) # outcome Gem::Exception
rescue Gem::Exception => error
  p error.message.include?("Failed to find gems")
end
File.write("fixture/doc", "")
p setup.install_rdoc

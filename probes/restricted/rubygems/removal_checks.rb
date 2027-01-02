# targets: Gem::Uninstaller#spec Gem::Uninstaller#gem_home Gem::Uninstaller#bin_dir Gem::Uninstaller#abort_on_dependent? Gem::Uninstaller#dependencies_ok? Gem::Uninstaller#path_ok? Gem::Uninstaller#formatted_program_filename Gem::Uninstaller#ask_if_ok Gem::Uninstaller#remove_executables Gem::Uninstaller#remove_plugins Gem::Uninstaller#remove_all Gem::Uninstaller#safe_delete Gem::Uninstaller#uninstall_gem Gem::Uninstaller#regenerate_plugins Gem::Uninstaller#uninstall Gem::Uninstaller#remove
require "rubygems"
require "rubygems/uninstaller"
require "stringio"
messages = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, messages, StringIO.new, false)
root = File.expand_path("sample")
FileUtils.mkdir_p("sample/specifications")
File.write("sample/specifications/paper-1.gemspec", 'Gem::Specification.new("paper", "1")')
File.write("sample/specifications/book-1.gemspec", 'Gem::Specification.new("book", "1") { |s| s.add_dependency("paper") }')
Gem.use_paths(root, [root])
Gem::Specification.reset
spec = Gem::Specification.find_by_name("paper")
options = { install_dir: root, bin_dir: "bin", abort_on_dependent: true }
remover = Gem::Uninstaller.new("paper", options)
p remover.spec, remover.gem_home == root, remover.bin_dir, remover.abort_on_dependent?
p remover.dependencies_ok?(spec), remover.path_ok?(root, spec), remover.formatted_program_filename("paper"), remover.ask_if_ok(spec)
p remover.remove_executables(spec), remover.remove_plugins(spec), remover.remove_all([])
p remover.safe_delete { File.delete("missing.file") }
begin
  remover.uninstall_gem(spec) # outcome Gem::DependencyRemovalException
rescue Gem::DependencyRemovalException => error
  p error.message
end
p remover.spec.name
remover.regenerate_plugins
absent = Gem::Uninstaller.new("missing", install_dir: File.expand_path("empty"))
begin
  absent.uninstall # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message
end
begin
  absent.remove(spec) # outcome Gem::GemNotInHomeException
rescue Gem::GemNotInHomeException => error
  p error.spec.full_name
end
p File.exist?("sample/specifications/paper-1.gemspec")

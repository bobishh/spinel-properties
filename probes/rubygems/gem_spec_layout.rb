# targets: Gem::Specification#bindir= Gem::Specification#bindir Gem::Specification#executable= Gem::Specification#executable Gem::Specification#executables= Gem::Specification#executables Gem::Specification#extensions= Gem::Specification#extensions Gem::Specification#test_file= Gem::Specification#test_file Gem::Specification#test_files= Gem::Specification#test_files Gem::Specification#extra_rdoc_files= Gem::Specification#extra_rdoc_files Gem::Specification#files= Gem::Specification#files Gem::Specification#rdoc_options= Gem::Specification#rdoc_options Gem::Specification#require_path= Gem::Specification#require_path Gem::Specification#autorequire= Gem::Specification#autorequire
require "rubygems"
s = Gem::Specification.new("sample","1.0")
s.date = "2001-01-01"
s.bindir = "tools"
p [:bindir, s.bindir]
s.executable = "abc"
p [:executable, s.executable]
s.executables = ["a","b"]
p [:executables, s.executables]
s.extensions = ["ext/sample/extconf.rb"]
p [:extensions, s.extensions]
s.test_file = "test/sample.rb"
p [:test_file, s.test_file]
s.test_files = ["test/a.rb","test/b.rb"]
p [:test_files, s.test_files]
s.extra_rdoc_files = ["docs/readme"]
p [:extra_rdoc_files, s.extra_rdoc_files]
s.files = ["lib/item.rb","lib/item.rb"]
p [:files, s.files]
s.rdoc_options = ["--inline-source"]
p [:rdoc_options, s.rdoc_options]
s.extensions = []
s.require_path = "src"
p [:require_path, s.require_path]
s.autorequire = "autoload"
p [:autorequire, s.autorequire]

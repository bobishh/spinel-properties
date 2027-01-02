# targets: Rake.add_rakelib Rake.load_rakefile Rake::DefaultLoader#load Rake::Application#add_import Rake::Application#add_loader Rake::Application#find_rakefile_location Rake::Application#have_rakefile Rake::Application#init Rake::Application#load_imports Rake::Application#load_rakefile Rake::Application#print_rakefile_directory Rake::Application#rake_require Rake::Application#raw_load_rakefile Rake::Application#handle_options
require "rake"
ENV.delete("RAKEOPT")
File.write("Rakefile","$events << :file\n")
File.write("local.rake","$events << :import\n")
File.write("marker.rb","$events << :default\n")
$events=[]
Rake.with_application do |a|
 a.init("local",["--silent"])
 Rake.add_rakelib("empty")
 p [a.have_rakefile,a.find_rakefile_location.first,a.handle_options(["--silent"]).class]
 a.add_loader("local",Rake::DefaultLoader.new)
 a.add_import("local.rake")
 a.load_imports
 a.load_rakefile
 a.raw_load_rakefile
 a.print_rakefile_directory(Dir.pwd)
 Rake.load_rakefile("Rakefile")
 Rake::DefaultLoader.new.load("marker.rb")
 p a.rake_require("local",["."],[])
 p $events
end

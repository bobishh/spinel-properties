# targets: Kernel.require Kernel.load Kernel.require_relative LoadError#path
File.write("owned_load.rb", "$loaded_fixture_count += 1\n")
$loaded_fixture_count = 0
p [:once, Kernel.require("./owned_load.rb"), Kernel.require("./owned_" + "load.rb"), $loaded_fixture_count]
p [:repeat, Kernel.load("./owned_load.rb"), $loaded_fixture_count]
begin
  Kernel.require_relative("missing_probe_fixture_419871")
rescue LoadError => e
  p [:missing, e.class, File.basename(e.path)]
end

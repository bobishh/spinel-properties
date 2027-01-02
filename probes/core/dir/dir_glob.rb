# targets: Dir.[] Dir.glob
Dir.mkdir("box")
Dir.mkdir("box/sub")
["z.rb", ".hidden.rb", "xy", "sub/a.rb", "sub/z"].each { |f| File.write("box/" + f, "") }
p [:plain, Dir["box/**/*.rb"]]
p [:dot, Dir.glob("**/*.rb", File::FNM_DOTMATCH, base: "box")]
p [:brace, Dir.glob(["box/{xy,z.rb}", "box/z.*"])]
p [:none, Dir["box/no*"]]
seen = []
p [:result, Dir.glob("box/sub/*") { |f| seen << f }, seen]

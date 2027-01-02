# targets: Bundler::EnvironmentPreserver#backup Bundler::EnvironmentPreserver#restore
require "bundler/environment_preserver"
k = Bundler::EnvironmentPreserver
keys = ["X","Y","Z"]
original = {"X"=>"seed","Z"=>"new","BUNDLER_ORIG_Z"=>"first"}
copy = k.new(original,keys).backup
p [:saved, copy["BUNDLER_ORIG_X"], copy["BUNDLER_ORIG_Y"] == k::INTENTIONALLY_NIL, copy["BUNDLER_ORIG_Z"]]
copy["X"] = "changed"
copy["Y"] = "added"
p [:restore, k.new(copy,keys).restore, original]

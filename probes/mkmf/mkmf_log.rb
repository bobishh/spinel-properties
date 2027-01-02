# targets: MakeMakefile::Logging.log_close MakeMakefile::Logging.log_open MakeMakefile::Logging.log_opened? MakeMakefile::Logging.logfile MakeMakefile::Logging.message MakeMakefile::Logging.open MakeMakefile::Logging.postpone MakeMakefile::Logging.quiet MakeMakefile::Logging.quiet= MakeMakefile.rm_f MakeMakefile.rm_rf MakeMakefile#message MakeMakefile#log_src MakeMakefile#checking_for
require "mkmf"
k=MakeMakefile::Logging
k.logfile("probe.log")
k.quiet=true
p [k.quiet,k.log_opened?]
k.log_open
k.message("local")
k.open {puts "sample"}
k.postpone {|f| f.write("one");"two"}
message("text")
log_src("x")
p checking_for("shape"){true}
k.log_close
p [File.read("probe.log").include?("sample"),k.log_opened?]
MakeMakefile.rm_f("probe.log")
Dir.mkdir("owned")
MakeMakefile.rm_rf("owned")
p [File.exist?("probe.log"),File.exist?("owned")]

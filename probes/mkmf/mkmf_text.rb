# targets: MakeMakefile.[] MakeMakefile.[]= MakeMakefile.config_string MakeMakefile.dir_re MakeMakefile#relative_from MakeMakefile#map_dir MakeMakefile#env_quote MakeMakefile#expand_command MakeMakefile#append_library MakeMakefile#merge_libs MakeMakefile#split_libs MakeMakefile#checking_message MakeMakefile#cpp_include MakeMakefile#winsep MakeMakefile#libpathflag
require "mkmf"
m=MakeMakefile
m["probe"]=Module.new
p [m["C"]==m,m["probe"].class]
p [m.config_string("ok",{"ok"=>"val"}){|s|s.size},m.config_string("missing",{}),m.dir_re("base").match?("$(base)/name")]
p [relative_from("x/y","base"), map_dir("$(rubylibdir)/script"),winsep("a/b")]
p [env_quote("X"=>"ab cd"),expand_command(["a","b"],{}),append_library("-la","b")]
p [merge_libs(["-la","-lb"],["-lb","-lc"]),split_libs("-la -lb","-lc")]
p [checking_message("int","sample.h"),cpp_include("stdio.h"),libpathflag(["a","b"]).class]

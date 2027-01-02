# targets: MakeMakefile#with_cflags MakeMakefile#with_cppflags MakeMakefile#with_ldflags MakeMakefile#with_config MakeMakefile#enable_config MakeMakefile#arg_config MakeMakefile#with_werror MakeMakefile#with_destdir MakeMakefile#cc_config MakeMakefile#dir_config MakeMakefile#install_dirs MakeMakefile#timestamp_file
require "mkmf"
p [arg_config("--fixture","default"),enable_config("fixture",false),with_config("fixture","fallback")]
p [dir_config("fixture", "input", "lib"),install_dirs.is_a?(Array),timestamp_file("local").class,cc_config.class]
p with_cflags("-DTEST") { false }
p with_cppflags("-DTEST") { false }
p with_ldflags("-L.") { false }
p with_werror("-O0") { |flag, opts| [flag,opts] }
p with_destdir("local")

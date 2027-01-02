# targets: MakeMakefile#cc_command MakeMakefile#cpp_command MakeMakefile#link_command MakeMakefile#link_config MakeMakefile#libpath_env MakeMakefile#mkintpath MakeMakefile#modified? MakeMakefile#typedef_expr MakeMakefile#werror_flag MakeMakefile#conftest_source MakeMakefile#depend_rules MakeMakefile#dummy_makefile MakeMakefile#configuration
require "mkmf"
p [cc_command.class,cpp_command("local.i").class,link_command("").class,link_config("").class,libpath_env.class]
p [mkintpath("a/b"),werror_flag("-O0").class,typedef_expr("int",[]),conftest_source.class]
p [modified?("absent",[]),depend_rules("foo.o: foo.c\n").class,dummy_makefile(".").class,configuration(".").class]

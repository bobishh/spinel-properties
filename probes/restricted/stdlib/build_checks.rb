# targets: MakeMakefile#append_cflags MakeMakefile#append_cppflags MakeMakefile#append_ldflags MakeMakefile#check_signedness MakeMakefile#check_sizeof MakeMakefile#convertible_int MakeMakefile#create_header MakeMakefile#create_makefile MakeMakefile#create_tmpsrc MakeMakefile#each_compile_rules MakeMakefile#egrep_cpp MakeMakefile#find_executable MakeMakefile#find_executable0 MakeMakefile#find_header MakeMakefile#find_library MakeMakefile#find_type MakeMakefile#have_const MakeMakefile#have_devel? MakeMakefile#have_framework MakeMakefile#have_func MakeMakefile#have_header MakeMakefile#have_library MakeMakefile#have_macro MakeMakefile#have_struct_member MakeMakefile#have_type MakeMakefile#have_typeof? MakeMakefile#have_var MakeMakefile#init_mkmf MakeMakefile#install_files MakeMakefile#install_rb MakeMakefile#macro_defined? MakeMakefile#mkmf_failed MakeMakefile#pkg_config MakeMakefile#scalar_ptr_type? MakeMakefile#scalar_type? MakeMakefile#try_cflags MakeMakefile#try_compile MakeMakefile#try_const MakeMakefile#try_constant MakeMakefile#try_cpp MakeMakefile#try_cppflags MakeMakefile#try_do MakeMakefile#try_func MakeMakefile#try_header MakeMakefile#try_ldflags MakeMakefile#try_link MakeMakefile#try_link0 MakeMakefile#try_run MakeMakefile#try_signedness MakeMakefile#try_static_assert MakeMakefile#try_type MakeMakefile#try_var MakeMakefile#what_type? MakeMakefile#xpopen MakeMakefile#xsystem
require "tmpdir"
require "stringio"
require "mkmf"

# A compiler failure and a fixed preprocessor stream. Never execute a command.
class DryBuild
  include MakeMakefile
  attr_reader :commands
  def initialize
    @commands = []
  end

  def system(env, *args)
    @commands << args
    false
  end

  def check
    init_mkmf
    MakeMakefile::Logging.quiet = true
    p [:toolchain, have_devel?, commands.length]
    $have_devel = true
    source = "int main(void) { return 0; }"
    p [:source, create_tmpsrc(source).include?("main"), try_do(source, "fixture"), try_link0(source)]
    p [:checks, try_func("sample", ""), try_var("sample"), try_type("demo_t"), try_const("SAMPLE"),
       try_constant("7"), try_signedness("demo_t", nil), try_static_assert("1"), try_header(source)]
    p [:scalars, scalar_ptr_type?("demo_t"), scalar_type?("demo_t")]
    p [:flags, try_cflags("-DDEMO", werror: false), try_cppflags("-DDEMO", werror: false),
       try_ldflags("-ldemo", werror: false)]
    p [:dispatch, xsystem("fixture"), xpopen("fixture", &:read), find_executable0("absent", ".")]
    p [:program, try_compile(source), try_cpp(source), try_link(source), try_run(source)]
    p [:cpp, egrep_cpp(/fixture/, "fixture"), macro_defined?("DEMO", "")]
    p [:headers, have_header("sample.h"), find_header("sample.h", "."), have_framework("Demo")]
    p [:functions, have_func("sample"), have_var("sample"), have_macro("SAMPLE"),
       have_library("sample"), find_library("sample", "func", ".")]
    p [:types, have_const("DEMO"), have_type("demo_t"), find_type("demo_t", "", "demo.h"),
       have_struct_member("struct demo", "data"), have_typeof?]
    p [:size, check_signedness("demo_t"), check_sizeof("demo_t"),
       what_type?("demo_t"), convertible_int("int")]
    old = [$CFLAGS.dup, $CPPFLAGS.dup, $LDFLAGS.dup]
    append_cflags("-DDEMO", werror: false)
    append_cppflags("-DDEMO", werror: false)
    append_ldflags("-ldemo", werror: false)
    p [:unchanged, old == [$CFLAGS, $CPPFLAGS, $LDFLAGS], commands.length]
    p [:tools, find_executable("absent", "."), pkg_config("absent")]
    Dir.mkdir("lib")
    File.write("lib/sample.rb", "")
    p install_rb([], "dest", ".")
    p install_files([], [["lib/*.rb", "dest", "lib"]], nil, ".")
    rules = []
    each_compile_rules { |rule| rules << rule }
    $defs << "-DDEMO=2"
    create_header
    create_makefile("sample", ".")
    p [rules.empty?, File.read("extconf.h").include?("DEMO 2"),
       File.read("Makefile").include?("sample"), mkmf_failed("sample")]
    MakeMakefile::Logging.log_close
  end
end

def IO.popen(*)
  yield StringIO.new("fixture\n")
end

ENV["PATH"] = ""
Dir.mktmpdir do |dir|
  Dir.chdir(dir) { DryBuild.new.check }
end

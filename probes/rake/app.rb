# targets: Rake::Application#name Rake::Application#options Rake::Application#original_dir Rake::Application#default_task_name Rake::Application#parse_task_string Rake::Application#collect_command_line_tasks Rake::Application#top_level_tasks Rake::Application#invoke_task Rake::Application#terminal_columns Rake::Application#terminal_columns= Rake::Application#terminal_width Rake::Application#tty_output= Rake::Application#tty_output? Rake::Application#truncate Rake::Application#truncate_output? Rake::Application#standard_rake_options Rake::Application#standard_exception_handling Rake::Application#set_default_options Rake::Application#unix? Rake::Application#windows? Rake::Application#rakefile Rake::Application#rakefile_location Rake.from_pathname Rake.each_dir_parent Rake::Win32.normalize Rake::Win32.windows?
require "rake"
require "pathname"
a=Rake::Application.new
a.set_default_options
p [a.name,a.options.is_a?(Object),a.original_dir==Dir.pwd,a.default_task_name,a.rakefile,a.rakefile_location,a.unix?,a.windows?]
p a.parse_task_string("task[a,b\\,c]")
a.collect_command_line_tasks(["first","two"])
p a.top_level_tasks
a.define_task(Rake::Task,:first){p :ran}
a.standard_exception_handling{a.invoke_task("first")}
a.tty_output=false
a.terminal_columns=28
p [a.terminal_columns,a.terminal_width,a.tty_output?,a.truncate("a long string here",9),a.truncate_output?,a.standard_rake_options.size>0]
p Rake.from_pathname(Pathname.new("a/b"))
Rake.each_dir_parent("/a/b"){|p0|p p0}
p [Rake::Win32.normalize("a/b"),Rake::Win32.windows?]

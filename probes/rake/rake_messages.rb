# targets: Rake::Application#display_cause_details Rake::Application#display_error_message Rake::Application#display_exception_backtrace Rake::Application#display_exception_details Rake::Application#display_exception_details_seen Rake::Application#display_exception_message_details Rake::Application#display_prerequisites Rake::Application#display_tasks_and_comments Rake::Application#has_cause? Rake::Application#top_level Rake::Application#trace
require "rake"
require "stringio"
a=Rake::Application.new
a.tty_output=false
a.terminal_columns=60
a.define_task(Rake::Task,:default) { puts "default" }
a.collect_command_line_tasks([])
e=RuntimeError.new("local")
e.set_backtrace(["local.rb:3:in 'test'"])
saved=[$stdout,$stderr]
begin
 $stdout=StringIO.new
 $stderr=StringIO.new
 a.top_level
 a.options.show_tasks=:tasks
 a.display_tasks_and_comments
 a.display_prerequisites
 a.display_cause_details(e)
 a.display_exception_backtrace(e)
 a.display_exception_details(e)
 a.display_exception_message_details(e)
 a.display_error_message(e)
 a.trace("fixture")
 seen=a.display_exception_details_seen
 shape=[a.has_cause?(e),seen.class,$stdout.string.include?("default"),$stderr.string.include?("local")]
ensure
 $stdout,$stderr=saved
end
p shape

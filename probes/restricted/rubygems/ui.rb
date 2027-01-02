# targets: Gem::StreamUI#ins Gem::StreamUI#outs Gem::StreamUI#errs Gem::StreamUI#tty? Gem::DefaultUserInteraction#ui= Gem::DefaultUserInteraction#ui Gem::StreamUI#say Gem::StreamUI#alert Gem::StreamUI#alert_warning Gem::StreamUI#alert_error Gem::StreamUI#ask Gem::StreamUI#ask_yes_no Gem::StreamUI#choose_from_list Gem::UserInteraction#say Gem::UserInteraction#alert Gem::UserInteraction#alert_warning Gem::UserInteraction#alert_error Gem::UserInteraction#ask Gem::UserInteraction#ask_yes_no Gem::UserInteraction#choose_from_list Gem::UserInteraction#verbose Gem::StreamUI#backtrace Gem::DefaultUserInteraction.use_ui Gem::DefaultUserInteraction#use_ui Gem::StreamUI#progress_reporter Gem::StreamUI#download_reporter Gem::SilentUI#progress_reporter Gem::SilentUI#download_reporter Gem::SilentUI::NullIO#puts Gem::SilentUI::NullIO#print Gem::SilentUI::NullIO#flush Gem::SilentUI::NullIO#tty? Gem::SilentUI::NullIO#gets Gem::StreamUI::SilentProgressReporter#updated Gem::StreamUI::SilentProgressReporter#done Gem::StreamUI::SilentProgressReporter#count Gem::StreamUI::SimpleProgressReporter#updated Gem::StreamUI::SimpleProgressReporter#done Gem::StreamUI::SimpleProgressReporter#count Gem::StreamUI::VerboseProgressReporter#updated Gem::StreamUI::VerboseProgressReporter#done Gem::StreamUI::VerboseProgressReporter#count Gem::StreamUI::SilentDownloadReporter#fetch Gem::StreamUI::SilentDownloadReporter#update Gem::StreamUI::SilentDownloadReporter#done Gem::StreamUI::ThreadedDownloadReporter#fetch Gem::StreamUI::ThreadedDownloadReporter#update Gem::StreamUI::ThreadedDownloadReporter#done Gem::StreamUI::ThreadedDownloadReporter#file_name Gem::StreamUI#terminate_interaction Gem::UserInteraction#terminate_interaction Gem::StreamUI#close Gem::SilentUI#close
require "rubygems"
require "rubygems/user_interaction"
require "stringio"
result = StringIO.new
error = StringIO.new
ui = Gem::StreamUI.new(StringIO.new("2\n9\n"),result,error,false)
p ui.ins.class.name,ui.outs.equal?(result),ui.errs.equal?(error),ui.tty?
reporter = Object.new.extend(Gem::UserInteraction)
reporter.ui = ui
p reporter.ui.equal?(ui)
[ui,reporter].each do |output|
  output.say("ready")
  output.alert("note")
  output.alert_warning("warning")
  output.alert_error("error")
  p output.ask("Name?"),output.ask_yes_no("Continue?",true),output.choose_from_list("Which?",["red","blue"])
end
reporter.verbose("extra")
failure = RuntimeError.new("missing")
failure.set_backtrace(["fixture:9"])
ui.backtrace(failure)
silent = Gem::SilentUI.new
Gem::DefaultUserInteraction.use_ui(silent) { p reporter.ui.equal?(silent) }
reporter.use_ui(silent) { p reporter.ui.equal?(silent) }
[ui,silent].each { |obj| p obj.progress_reporter(2,"start").class.name,obj.download_reporter.class.name }
null = silent.ins
null.puts("ignored")
null.print("ignored")
null.flush
p null.tty?,null.gets
[Gem::StreamUI::SilentProgressReporter,Gem::StreamUI::SimpleProgressReporter,Gem::StreamUI::VerboseProgressReporter].each do |klass|
  progress = klass.new(result,2,"start")
  progress.updated("first")
  progress.updated("second")
  progress.done
  p progress.count
end
[Gem::StreamUI::SilentDownloadReporter,Gem::StreamUI::ThreadedDownloadReporter].each do |klass|
  download = klass.new(result)
  download.fetch("sample.gem",12)
  download.update(12)
  download.done
  p download.file_name if download.respond_to?(:file_name)
end
p result.string,error.string
begin
  ui.terminate_interaction(3) # outcome Gem::SystemExitException
rescue Gem::SystemExitException => ex
  p ex.exit_code
end
begin
  reporter.terminate_interaction(4) # outcome Gem::SystemExitException
rescue Gem::SystemExitException => ex
  p ex.exit_code
end
ui.close
silent.close

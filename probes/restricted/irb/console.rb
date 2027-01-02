# targets: IRB.print_usage IRB::Frame#bottom IRB::Frame#top IRB::Frame#trace_func IRB::Frame.bottom IRB::Frame.sender IRB::Frame.top IRB::Notifier.def_notifier IRB::Notifier::AbstractNotifier#exec_if IRB::Notifier::AbstractNotifier#notify? IRB::Notifier::AbstractNotifier#pp IRB::Notifier::AbstractNotifier#ppx IRB::Notifier::AbstractNotifier#prefix IRB::Notifier::AbstractNotifier#print IRB::Notifier::AbstractNotifier#printf IRB::Notifier::AbstractNotifier#printn IRB::Notifier::AbstractNotifier#puts IRB::Notifier::CompositeNotifier#def_notifier IRB::Notifier::CompositeNotifier#level IRB::Notifier::CompositeNotifier#level= IRB::Notifier::CompositeNotifier#level_notifier IRB::Notifier::CompositeNotifier#level_notifier= IRB::Notifier::CompositeNotifier#notifiers IRB::Notifier::LeveledNotifier#<=> IRB::Notifier::LeveledNotifier#level IRB::Notifier::LeveledNotifier#notify? IRB::Notifier::NoMsgNotifier#notify?
require "rubygems"
require "irb"
require "irb/notifier"
require "irb/help"
require "stringio"
class LocalHelp
  def find(name)
    raise unless name == "irb/help-message"
    "usage.txt"
  end
  def puts(message) = $stdout.puts(message)
end
File.write("usage.txt","Usage\n\n\nFlags # internal\n")
IRB.conf[:LC_MESSAGES] = LocalHelp.new
IRB.print_usage # outcome: double
log = IRB::Notifier.def_notifier("demo ")
low = log.def_notifier(1,"low ")
high = log.def_notifier(2,"high ")
p [log.notify?,log.notifiers.size,log.level_notifier.notify?,low.prefix,low.notify?,high.notify?,low <=> high]
log.level = 1
p [log.level.level,low.notify?,high.notify?]
log.level_notifier = high
p [high.notify?,log.level_notifier.level]
log.print("start\n")
log.printn("line")
log.printf("%d\n",3)
log.puts("value")
log.pp([1,2])
log.ppx("item ",:ok)
log.exec_if { |output| p output.class.name }
require "irb/frame"
set_trace_func nil
frame = IRB::Frame.new
frame.trace_func("call","fixture.rb",1,:demo,binding)
p [frame.top.class.name,frame.bottom.class.name]
frame.trace_func("return","fixture.rb",1,:demo,binding)
IRB::Frame.instance_variable_set(:@backtrace,frame)
p [IRB::Frame.bottom.class.name,IRB::Frame.top.class.name,IRB::Frame.sender.class.name]

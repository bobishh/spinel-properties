# targets: OptionParser::ParseError#additional OptionParser::ParseError#additional= OptionParser::ParseError#args OptionParser::ParseError#inspect OptionParser::ParseError#message OptionParser::ParseError#reason OptionParser::ParseError#reason= OptionParser::ParseError#recover OptionParser::ParseError#set_backtrace OptionParser::ParseError#set_option OptionParser::ParseError#to_s OptionParser::ParseError.filter_backtrace
require "optparse"
e = OptionParser::ParseError.new("value")
p [:empty, e.reason, e.args, e.additional]
e.reason = "bad value"
e.additional = "extra"
e.set_option("--name", false)
e.set_backtrace(["fixture.rb:2"])
p [:set, e.reason, e.args, e.additional, e.inspect, e.message, e.to_s, e.backtrace]
p [:restore, e.recover(["tail"]), OptionParser::ParseError.filter_backtrace(["fixture.rb:4"])]
e.set_option("--key=x", true)
p [:replace, e.args]

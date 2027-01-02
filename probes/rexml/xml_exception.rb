# targets: REXML::ParseException#context REXML::ParseException#continued_exception REXML::ParseException#continued_exception= REXML::ParseException#line REXML::ParseException#parser REXML::ParseException#parser= REXML::ParseException#position REXML::ParseException#source REXML::ParseException#source= REXML::ParseException#to_s
require "rexml/document"
begin
  REXML::Document.new("<r><x></r>")
rescue REXML::ParseException => e
  p [:location, e.line, e.position, e.context, e.to_s.include?("x")]
  err = REXML::ParseException.new("failed")
  err.parser = e.parser
  err.source = e.source
  err.continued_exception = e
  p [:links, err.parser == e.parser, err.source == e.source, err.continued_exception == e]
end

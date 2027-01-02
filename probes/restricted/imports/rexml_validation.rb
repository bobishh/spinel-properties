# targets: REXML::Validation::Choice#<< REXML::Validation::Choice#expected REXML::Validation::Choice#inspect REXML::Validation::Choice#matches? REXML::Validation::Choice#next REXML::Validation::Choice#reset REXML::Validation::Event#== REXML::Validation::Event#done? REXML::Validation::Event#event_arg REXML::Validation::Event#event_arg= REXML::Validation::Event#event_type REXML::Validation::Event#inspect REXML::Validation::Event#matches? REXML::Validation::Event#single? REXML::Validation::Event#to_s REXML::Validation::Interleave#expected REXML::Validation::Interleave#inspect REXML::Validation::Interleave#matches? REXML::Validation::Interleave#next REXML::Validation::Interleave#next_current REXML::Validation::Interleave#reset REXML::Validation::OneOrMore#expected REXML::Validation::OneOrMore#matches? REXML::Validation::OneOrMore#next REXML::Validation::OneOrMore#reset REXML::Validation::Optional#expected REXML::Validation::Optional#matches? REXML::Validation::Optional#next REXML::Validation::Ref#inspect REXML::Validation::Ref#to_s REXML::Validation::RelaxNG#count REXML::Validation::RelaxNG#count= REXML::Validation::RelaxNG#current REXML::Validation::RelaxNG#current= REXML::Validation::RelaxNG#receive REXML::Validation::RelaxNG#references REXML::Validation::Sequence#matches? REXML::Validation::State#<< REXML::Validation::State#expected REXML::Validation::State#inspect REXML::Validation::State#next REXML::Validation::State#previous= REXML::Validation::State#reset REXML::Validation::State#to_s REXML::Validation::Validator#dump REXML::Validation::Validator#reset REXML::Validation::Validator#validate REXML::Validation::ZeroOrMore#expected REXML::Validation::ZeroOrMore#next
require "rubygems"
require "rexml/document"
require "rexml/validation/relaxng"
validation = REXML::Validation
schema = '<element name="note"><text/></element>'
validator = validation::RelaxNG.new(schema)
validator.count = validator.count
validator.current = validator.current
p [validator.count, validator.references]
validator.dump
start = [:start_element, "note", {}]
validator.validate(start)
validator.receive([:text, "item"])
validator.validate([:end_element, "note"])
validator.validate([:end_document])
validator.reset
begin
  validator.validate([:start_element, "wrong", {}])
rescue REXML::Validation::ValidationException => error
  p error.class
end
event = validation::Event.new(:start_element, "item")
event.event_arg = "note"
p [event.event_type, event.event_arg, event.single?, event.done?, event.inspect, event.to_s]
p [event.matches?(start), event == validation::Event.new(:start_element, "note")]
ref = validation::Ref.new("item")
p [ref.inspect, ref.to_s]
opening = [:start_element, "element", {"name" => "note"}]
closing = [:end_element, "element"]
sequence = validation::Sequence.new(validator)
sequence.previous = validator.current
sequence << opening
sequence << closing
p [sequence.expected, sequence.inspect, sequence.to_s, sequence.matches?(start), sequence.next(start).class]
sequence.reset
optional = validation::Optional.new(validator)
optional << opening
optional << closing
p [optional.matches?(start), optional.next(start).class, optional.expected]
many = validation::ZeroOrMore.new(validator)
many << opening
many << closing
p [many.next(start).class, many.expected]
some = validation::OneOrMore.new(validator)
some << opening
some << closing
p [some.matches?(start), some.next(start).class, some.expected]
some.reset
choice = validation::Choice.new(validator)
choice << opening
choice << closing
p [choice.inspect, choice.matches?(start), choice.expected, choice.next(start).class]
choice.reset
interleave = validation::Interleave.new(validator)
interleave << opening
interleave << closing
p [interleave.inspect, interleave.matches?(start), interleave.expected]
interleave.next_current(start)
p interleave.next(start).class
interleave.reset

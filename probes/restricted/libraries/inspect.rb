# targets: Tempfile#pretty_print Tempfile#pretty_print_cycle Tempfile#pretty_print_instance_variables Tempfile#to_json Tempfile#to_yaml Tempfile#pretty_print_inspect
require "pp"
require "json"
require "psych"
require "tempfile"
file = Tempfile.new("format", ".")
begin
  out = +""
  pp = PP.new(out)
  file.pretty_print(pp)
  pp.flush
  p out.include?("File")
  out.clear
  file.pretty_print_cycle(pp)
  pp.flush
  p [out.include?("File"), out.include?("...")]
  p file.pretty_print_instance_variables
  p [file.to_json.include?("File"), file.to_yaml.include?("File")]
  begin
    file.pretty_print_inspect # outcome RuntimeError
  rescue RuntimeError => e
    raise unless e.message.include?("pretty_print is not overridden")
    p e.message
  end
ensure
  file.close!
end

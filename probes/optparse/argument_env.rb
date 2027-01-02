# targets: OptionParser#abort OptionParser#environment OptionParser#help_exit
require "optparse"
parser=OptionParser.new
parser.program_name="example"
parser.banner="Usage: example [--tag NAME]"
parser.on("--tag NAME") { |tag| p [:tag,tag] }
key="TEST_OPT_SAMPLE"
ENV.delete(key)
p [:missing,parser.environment(key)]
ENV[key]='--tag "one two" three'
p [:extra,parser.environment(key)]
begin
  parser.help_exit
rescue SystemExit => error
  p [:help,error.status]
end
begin
  parser.abort("missing value")
rescue SystemExit => error
  p [:abort,error.status]
end

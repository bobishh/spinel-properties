# targets: GetoptLong#ordering GetoptLong#ordering= GetoptLong#quiet GetoptLong#quiet? GetoptLong#quiet= GetoptLong#each GetoptLong#each_option GetoptLong#get_option GetoptLong#get GetoptLong#set_options GetoptLong#terminate GetoptLong#terminated? GetoptLong#error GetoptLong#error? GetoptLong#error_message
require "getoptlong"
ARGV.replace(["-f", "a", "--name=two", "--", "--more"])
opt = GetoptLong.new(["--flag", "-f", GetoptLong::NO_ARGUMENT], ["--name", GetoptLong::REQUIRED_ARGUMENT])
opt.quiet = true
opt.ordering = GetoptLong::PERMUTE
p [opt.quiet, opt.quiet?, opt.ordering, opt.get, opt.get_option, opt.get, opt.terminated?, ARGV]
ARGV.replace(["-f", "-f"])
opt = GetoptLong.new
opt.set_options(["-f", GetoptLong::NO_ARGUMENT])
opt.each { |k,v| p [:entry, k, v] }
p [:closed,opt.terminate,opt.terminated?]
ARGV.replace(["--unknown"])
opt = GetoptLong.new(["--ok", GetoptLong::NO_ARGUMENT])
opt.quiet = true
begin
  opt.each_option { |k,v| p [k,v] }
rescue GetoptLong::InvalidOption => e
  p [e.class, opt.error, opt.error?, opt.error_message]
end

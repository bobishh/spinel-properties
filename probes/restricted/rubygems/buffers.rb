# targets: Gem::Net::HTTPResponse::Inflater#read Gem::Net::HTTPResponse::Inflater#read_all Gem::Net::HTTPResponse::Inflater#finish Gem::Net::HTTPResponse::Inflater#bytes_inflated Gem::Net::HTTPResponse::Inflater#inflate_adapter Gem::Timeout.ensure_timeout_thread_created Gem::Timeout.timeout Gem::Timeout::Error.handle_timeout Gem::Timeout::ExitException#exception Gem::OptionParser#help_exit Gem::OptionParser#abort
require "rubygems"
require "rubygems/vendored_net_http"
require "rubygems/vendored_timeout"
require "rubygems/vendored_optparse"
require "stringio"
require "zlib"
bytes = Zlib.gzip("one two three")
k = Gem::Net::HTTPResponse::Inflater
io = Gem::Net::BufferedIO.new(StringIO.new(bytes))
decoder = k.new(io)
text = +""
decoder.read(3,text)
decoder.read_all(text)
decoder.finish
p text,decoder.bytes_inflated
output = +""
second = k.new(Gem::Net::BufferedIO.new(StringIO.new))
second.inflate_adapter(output) << bytes.dup
second.finish
p output
t = Gem::Timeout
t.ensure_timeout_thread_created
p t.timeout(10) { |duration| duration }
p t::Error.handle_timeout("fixture") { |ex| ex.exception.equal?(ex) }
begin
  t::Error.handle_timeout("fixture") { |ex| raise ex }
rescue t::Error => error
  p error.message
end
opts = Gem::OptionParser.new("Fixture flags")
opts.program_name = "sample"
begin
  opts.help_exit # outcome SystemExit
rescue SystemExit => ex
  p ex.status
end
begin
  opts.abort("missing option") # outcome SystemExit
rescue SystemExit => ex
  p ex.status
end

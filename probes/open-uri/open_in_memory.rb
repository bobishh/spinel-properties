# targets: OpenURI.open_uri OpenURI.open_loop OpenURI::OpenRead#open OpenURI::OpenRead#read
require "open-uri"
class LocalInput < URI::Generic
 include OpenURI::OpenRead
 def buffer_open(buf,proxy,options)
   buf << "from memory"
   buf.io.rewind
   buf.io.status=["200","OK"]
 end
end
input=LocalInput.build(scheme:"fixture",path:"/abc")
options={proxy:false}
p input.read(options)
p input.open(options){|io|[io.status,io.read(4)]}
p OpenURI.open_uri(input,options){|io|io.read}
p OpenURI.open_loop(input,options).read

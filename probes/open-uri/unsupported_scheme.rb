# targets: OpenURI.open_http URI::HTTP#buffer_open URI::FTP#buffer_open
require "open-uri"
invalid=[URI::Generic.build(scheme:"local",path:"/"),nil,nil]
http=URI::HTTP.build(path:"/")
ftp=URI::FTP.build(path:"/item")
buffer=OpenURI::Buffer.new
begin
 OpenURI.open_http(buffer,http,invalid,{})
rescue RuntimeError => e
 p [e.class,e.message]
end
[http,ftp].each do |u|
 begin
   u.buffer_open(buffer,invalid,{})
 rescue RuntimeError => e
   p [u.class,e.class,e.message]
 end
end

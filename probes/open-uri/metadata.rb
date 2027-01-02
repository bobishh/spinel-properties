# targets: OpenURI::Buffer#<< OpenURI::Buffer#io OpenURI::Buffer#size OpenURI::HTTPError#io OpenURI::HTTPRedirect#uri OpenURI::Meta#base_uri OpenURI::Meta#base_uri= OpenURI::Meta#charset OpenURI::Meta#content_encoding OpenURI::Meta#content_type OpenURI::Meta#content_type_parse OpenURI::Meta#last_modified OpenURI::Meta#meta OpenURI::Meta#meta_add_field OpenURI::Meta#meta_add_field2 OpenURI::Meta#meta_setup_encoding OpenURI::Meta#metas OpenURI::Meta#status OpenURI::Meta#status= OpenURI::Meta.init Kernel.URI OpenURI.check_options OpenURI.redirectable? OpenURI.scan_open_optional_arguments
require "open-uri"
buf=OpenURI::Buffer.new
buf << "a"
buf << "bc"
p [buf.size,buf.io.string]
u=Kernel.URI("https://example.invalid/x")
io=StringIO.new(+"test")
OpenURI::Meta.init(io)
io.base_uri=u
io.status=["200","OK"]
io.meta_add_field("Content-Type","text/plain; charset=UTF-8")
io.meta_add_field2("X-Test",["one","two"])
io.meta_add_field("Content-Encoding","gzip")
io.meta_add_field("Last-Modified","Thu, 01 Jan 1970 00:00:00 GMT")
io.meta_setup_encoding
p [io.base_uri.path,io.status,io.content_type,io.charset,io.content_encoding,io.last_modified.to_i,io.content_type_parse]
p [io.meta["x-test"],io.metas["x-test"]]
p [OpenURI::HTTPError.new("x",io).io.equal?(io),OpenURI::HTTPRedirect.new("x",io,u).uri==u]
p OpenURI.redirectable?(u,u)
p OpenURI.scan_open_optional_arguments("r",{})
begin
 OpenURI.check_options(invalid_fixture:true)
rescue ArgumentError => e
 p e.class
end

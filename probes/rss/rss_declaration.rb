# targets: RSS::ListenerMixin#xmldecl
require "rss"
class FeedListener < RSS::BaseListener
  include RSS::ListenerMixin
end
[["1.0","UTF-8",true],["1.0",nil,nil]].each do |version,encoding,standalone|
  listener = FeedListener.new
  listener.do_validate = false
  listener.xmldecl(version,encoding,standalone)
  listener.tag_start("rss",{"version"=>"2.0"})
  listener.tag_end("rss")
  p [:declaration,listener.rss.version,listener.rss.encoding,listener.rss.standalone]
end

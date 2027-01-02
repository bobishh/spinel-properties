# targets: Gem::Net::HTTP#start Gem::Net::HTTP#get Gem::Net::HTTP#head Gem::Net::HTTP#post Gem::Net::HTTP#patch Gem::Net::HTTP#put Gem::Net::HTTP#proppatch Gem::Net::HTTP#lock Gem::Net::HTTP#unlock Gem::Net::HTTP#options Gem::Net::HTTP#propfind Gem::Net::HTTP#delete Gem::Net::HTTP#move Gem::Net::HTTP#copy Gem::Net::HTTP#mkcol Gem::Net::HTTP#trace Gem::Net::HTTP#request_get Gem::Net::HTTP#request_head Gem::Net::HTTP#request_post Gem::Net::HTTP#request_put Gem::Net::HTTP#get2 Gem::Net::HTTP#head2 Gem::Net::HTTP#post2 Gem::Net::HTTP#put2 Gem::Net::HTTP#send_request Gem::Net::HTTP#request Gem::Net::HTTP.start Gem::Net::HTTP.get Gem::Net::HTTP.get_response Gem::Net::HTTP.post Gem::Net::HTTP.put Gem::Net::HTTP.post_form Gem::Net::HTTP.get_print Gem::Request::HTTPPool#checkout Gem::Request::HTTPPool#checkin Gem::Request#connection_for Gem::Request#reset Gem::Request#fetch Gem::Request#perform_request Gem::RemoteFetcher#fetch_http Gem::RemoteFetcher#request
require "rubygems"
require "rubygems/vendored_net_http"
require "rubygems/remote_fetcher"
require "rubygems/request"
require "stringio"
class FixtureWire < StringIO
  def initialize
    super()
    @received = +""
  end
  def write_nonblock(data,exception:true)
    @received << data
    data.bytesize
  end
  def read_nonblock(count,buf=nil,exception:true)
    if @received.length > 0
      verb = @received.split.first
      raise "request line" unless @received.include?("HTTP/1.1")
      @received.clear
      self.string = "HTTP/1.1 200 OK\r\nContent-Length: #{verb.length}\r\nConnection: close\r\n\r\n#{verb}"
    end
    super
  end
end
class FixtureHTTP < Gem::Net::HTTP
  private
  def connect
    @socket = Gem::Net::BufferedIO.new(FixtureWire.new)
  end
end
uri = Gem::URI.parse("http://example.invalid/item")
h = FixtureHTTP.new("example.invalid",80,nil)
h.start do |http|
  p http.get("/").body,http.head("/").code,http.post("/","abc").body,http.patch("/","abc").body,http.put("/","abc").body
  p http.proppatch("/","a").body,http.lock("/","a").body,http.unlock("/","a").body,http.options("/").body,http.propfind("/").body
  p http.delete("/").body,http.move("/").body,http.copy("/").body,http.mkcol("/").body,http.trace("/").body
  p http.request_get("/").body,http.request_head("/").code,http.request_post("/","a").body,http.request_put("/","b").body
  p http.get2("/").body,http.head2("/").code,http.post2("/","a").body,http.put2("/","b").body
  p http.send_request("GET","/").body,http.request(Gem::Net::HTTP::Get.new("/")).body
end
FixtureHTTP.start("example.invalid",80,nil) { |http| p http.started? }
p FixtureHTTP.get(uri),FixtureHTTP.get_response(uri).code,FixtureHTTP.post(uri,"a").body,FixtureHTTP.put(uri,"b").body,FixtureHTTP.post_form(uri,{"x"=>"y"}).body
FixtureHTTP.get_print(uri)
puts
Gem::Request::ConnectionPools.client = FixtureHTTP
pool = Gem::Request::ConnectionPools.new(nil,[]).pool_for(uri)
conn = pool.checkout
p conn.started?
pool.checkin(conn)
req = Gem::Request.new(uri,Gem::Net::HTTP::Get,nil,pool)
active = req.connection_for(uri)
req.reset(active)
pool.checkin(active)
p req.fetch.body,req.perform_request(Gem::Net::HTTP::Get.new("/")).body
pool.close_all
fetcher = Gem::RemoteFetcher.new(:no_proxy)
p fetcher.fetch_http(uri),fetcher.request(uri,Gem::Net::HTTP::Get).body
fetcher.close_all

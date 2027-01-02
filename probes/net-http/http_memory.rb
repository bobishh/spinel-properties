# targets: Net::HTTP#start Net::HTTP#get Net::HTTP#head Net::HTTP#get2 Net::HTTP#head2 Net::HTTP#put Net::HTTP#post Net::HTTP#post2 Net::HTTP#put2 Net::HTTP#patch Net::HTTP#request Net::HTTP#request_get Net::HTTP#request_head Net::HTTP#request_post Net::HTTP#request_put Net::HTTP#send_request Net::HTTP#copy Net::HTTP#delete Net::HTTP#lock Net::HTTP#mkcol Net::HTTP#move Net::HTTP#options Net::HTTP#propfind Net::HTTP#proppatch Net::HTTP#trace Net::HTTP#unlock Net::HTTP.start Net::HTTP.get Net::HTTP.get_print Net::HTTP.get_response Net::HTTP.post Net::HTTP.put Net::HTTP.post_form Net::HTTPGenericRequest#exec
require "net/http"
require "stringio"

class ReplyStream < StringIO
  def initialize
    super("HTTP/1.1 200 OK\r\nConnection: close\r\nContent-Length: 2\r\n\r\nok")
    @sent = +""
  end

  def write_nonblock(data, exception: true)
    @sent << data
    data.bytesize
  end

  def close
    unless closed?
      headers, body = @sent.split("\r\n\r\n", 2)
      p [:sent, headers.lines.first.chomp, headers.lines.grep(/^Depth:/i).map(&:chomp), body]
      super
    end
  end
end

class MemoryHTTP < Net::HTTP
  def self.new(host, port = nil, *)
    super(host, port, nil)
  end

  private

  def connect
    @socket = Net::BufferedIO.new(ReplyStream.new)
  end
end

path = "/item"
uri = URI.parse("http://example.invalid/item")
http = MemoryHTTP.new(uri.host)
http.start do |client|
  p [:started, client.started?, client.equal?(http)]
  p [:basic, client.get(path).body, client.head(path).body, client.put(path, "a").code,
     client.post(path, "b").body, client.patch(path, "c").code]
  p [:legacy, client.get2(path).body, client.head2(path).body, client.put2(path, "d").code, client.post2(path, "e").body]
  p [:requests, client.request(Net::HTTP::Get.new(path)).code, client.request_get(path).body,
     client.request_head(path).body, client.request_post(path, "f").body, client.request_put(path, "g").body,
     client.send_request("OPTIONS", path).code]
  destination = {"Destination" => "/copy"}
  p [:collection, client.mkcol(path).code, client.copy(path, destination).code,
     client.move(path, destination).code, client.delete(path).code]
  p [:metadata, client.lock(path, "a").code, client.propfind(path).code,
     client.proppatch(path, "b").code, client.unlock(path, "").code,
     client.options(path).code, client.trace(path).code]
  begin
    client.start
  rescue IOError => e
    p [:already_started, e.class, client.started?]
  end
end
p [:finished, http.started?]
p [:class_start, MemoryHTTP.start(uri.host) { |c| [c.started?, c.head(path).code] }]
p [:get, MemoryHTTP.get(uri), MemoryHTTP.get_response(uri).code]
printed = MemoryHTTP.get_print(uri)
p [:printed, printed]
p [:send, MemoryHTTP.post(uri, "p").body, MemoryHTTP.put(uri, "q").body,
   MemoryHTTP.post_form(uri, {"a" => "b c"}).code]
out = StringIO.new
req = Net::HTTP::Post.new(path, "Content-Type" => "text/plain")
req.body = "one"
req.exec(Net::BufferedIO.new(out), "1.1", path)
p [:encoded, out.string.lines.first.chomp, out.string.include?("Content-Length: 3"), out.string.split("\r\n\r\n").last]

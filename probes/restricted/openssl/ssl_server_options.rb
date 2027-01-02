# targets: OpenSSL::SSL::SSLServer#close OpenSSL::SSL::SSLServer#listen OpenSSL::SSL::SSLServer#shutdown OpenSSL::SSL::SSLServer#start_immediately OpenSSL::SSL::SSLServer#start_immediately= OpenSSL::SSL::SSLServer#to_io
require "openssl"

class LocalEndpoint
  attr_reader :events

  def initialize
    @events = []
  end

  def listen(backlog)
    @events << [:listen, backlog]
  end

  def shutdown(how)
    @events << [:shutdown, how]
  end

  def close
    @events << :close
  end
end

endpoint = LocalEndpoint.new
context = OpenSSL::SSL::SSLContext.new
context.session_id_context = "garden"
server = OpenSSL::SSL::SSLServer.new(endpoint, context)
p [server.start_immediately, server.to_io.equal?(endpoint)]
server.start_immediately = false
server.listen(4)
server.shutdown(Socket::SHUT_RDWR)
server.close
p [server.start_immediately, endpoint.events]

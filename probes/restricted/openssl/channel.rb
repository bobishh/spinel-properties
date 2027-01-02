# targets: OpenSSL::SSL::SSLContext#add_certificate OpenSSL::SSL::SSLContext#keylog_cb OpenSSL::SSL::SSLContext#keylog_cb= OpenSSL::SSL::SSLContext#session_add OpenSSL::SSL::SSLContext#session_remove OpenSSL::SSL::SSLServer#accept OpenSSL::SSL::SSLSocket#accept OpenSSL::SSL::SSLSocket#accept_nonblock OpenSSL::SSL::SSLSocket#connect OpenSSL::SSL::SSLSocket#connect_nonblock OpenSSL::SSL::SSLSocket#export_keying_material OpenSSL::SSL::SSLSocket#finished_message OpenSSL::SSL::SSLSocket#group OpenSSL::SSL::SSLSocket#peer_cert OpenSSL::SSL::SSLSocket#peer_cert_chain OpenSSL::SSL::SSLSocket#peer_finished_message OpenSSL::SSL::SSLSocket#peer_sigalg OpenSSL::SSL::SSLSocket#post_connection_check OpenSSL::SSL::SSLSocket#session OpenSSL::SSL::SSLSocket#session= OpenSSL::SSL::SSLSocket#session_reused? OpenSSL::SSL::SSLSocket#sigalg OpenSSL::SSL::SSLSocket#sysread OpenSSL::SSL::SSLSocket#syswrite OpenSSL::SSL::SSLSocket#tmp_key OpenSSL::SSL::SSLSocket#verify_result OpenSSL::SSL::SSLSocket.open OpenSSL::SSL::Session#== OpenSSL::SSL::Session#id OpenSSL::SSL::Session#time OpenSSL::SSL::Session#time= OpenSSL::SSL::Session#timeout OpenSSL::SSL::Session#timeout= OpenSSL::SSL::Session#to_der OpenSSL::SSL::Session#to_pem OpenSSL::SSL::Session#to_text
require "openssl"
require "socket"

# Both endpoints are disposable UNIX sockets inside this process.
key = OpenSSL::PKey::EC.generate("prime256v1")
cert = OpenSSL::X509::Certificate.new
cert.version = 2
cert.serial = 1
cert.subject = cert.issuer = OpenSSL::X509::Name.parse("/CN=garden.invalid")
cert.public_key = key
cert.not_before = Time.now - 60
cert.not_after = Time.now + 3600
cert.add_extension(OpenSSL::X509::ExtensionFactory.new.create_extension("subjectAltName", "DNS:garden.invalid"))
cert.sign(key, OpenSSL::Digest.new("SHA256"))
store = OpenSSL::X509::Store.new
store.add_cert(cert)
server = OpenSSL::SSL::SSLContext.new
server.add_certificate(cert, key)
server.session_id_context = "garden"
client = OpenSSL::SSL::SSLContext.new
client.verify_mode = OpenSSL::SSL::VERIFY_PEER
client.cert_store = store
client.verify_hostname = true
client.keylog_cb = nil
p client.keylog_cb.nil?

# A local transport adapter supplies an already connected pair for open and accept.
class LocalListener
  def initialize(io)
    @io = io
  end
  def accept
    @io
  end
end
class TCPSocket
  class << self
    attr_accessor :local_endpoint
    def open(*args)
      local_endpoint
    end
  end
end
UNIXSocket.pair do |left, right|
  TCPSocket.local_endpoint = left
  listener = OpenSSL::SSL::SSLServer.new(LocalListener.new(right), server)
  listener.start_immediately = false
  peer = listener.accept
  socket = OpenSSL::SSL::SSLSocket.open("garden.invalid", 443, context: client)
  socket.hostname = "garden.invalid"
  task = Thread.new do
    peer.accept
    peer.syswrite(peer.sysread(4))
  end
  socket.connect
  p socket.post_connection_check("garden.invalid")
  p [socket.verify_result == OpenSSL::X509::V_OK, socket.peer_cert == cert, socket.peer_cert_chain.first == cert]
  p [socket.syswrite("test"), socket.sysread(4)]
  task.value
  p [!socket.group.nil?, !socket.peer_sigalg.nil?, !peer.sigalg.nil?, !socket.tmp_key.nil?]
  p [!socket.session_reused?, !socket.finished_message.empty?, !socket.peer_finished_message.empty?]
  p socket.export_keying_material("EXPORTER-garden", 32).bytesize
  sample = socket.session
  p [sample.id.is_a?(String), sample.time.is_a?(Time), sample.timeout.positive?]
  copy = OpenSSL::SSL::Session.new(sample.to_der)
  p [sample == copy, !sample.to_text.empty?, !sample.to_pem.empty?]
  copy.time = sample.time
  copy.timeout = 120
  p copy.timeout
  cache = OpenSSL::SSL::SSLContext.new
  p [cache.session_add(copy), cache.session_remove(copy)]
  UNIXSocket.pair do |a, b|
    other = OpenSSL::SSL::SSLSocket.new(a, client)
    other.hostname = "garden.invalid"
    other.session = copy
    p other.connect_nonblock(exception: false)
    acceptor = OpenSSL::SSL::SSLSocket.new(b, server)
    p acceptor.accept_nonblock(exception: false)
  end
end

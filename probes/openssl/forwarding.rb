# targets: OpenSSL::SSL::SocketForwarder#addr OpenSSL::SSL::SocketForwarder#close_on_exec= OpenSSL::SSL::SocketForwarder#close_on_exec? OpenSSL::SSL::SocketForwarder#closed? OpenSSL::SSL::SocketForwarder#do_not_reverse_lookup= OpenSSL::SSL::SocketForwarder#fcntl OpenSSL::SSL::SocketForwarder#fileno OpenSSL::SSL::SocketForwarder#getsockopt OpenSSL::SSL::SocketForwarder#local_address OpenSSL::SSL::SocketForwarder#peeraddr OpenSSL::SSL::SocketForwarder#remote_address OpenSSL::SSL::SocketForwarder#setsockopt OpenSSL::SSL::SocketForwarder#timeout OpenSSL::SSL::SocketForwarder#timeout= OpenSSL::SSL::SocketForwarder#wait OpenSSL::SSL::SocketForwarder#wait_readable OpenSSL::SSL::SocketForwarder#wait_writable
require "openssl"

class ValueStore
  attr_accessor :timeout, :do_not_reverse_lookup
  attr_writer :close_on_exec

  def fileno = :synthetic
  def addr = :here
  def peeraddr = :there
  def local_address = :local
  def remote_address = :remote
  def closed? = false
  def close_on_exec? = @close_on_exec
  def wait(*args) = [:wait, args]
  def wait_readable(*args) = [:readable, args]
  def wait_writable(*args) = [:writable, args]
  def fcntl(*args) = [:control, args]

  def setsockopt(group, label, value)
    @option = [group, label, value]
  end

  def getsockopt(group, label)
    @option.last if @option.first(2) == [group, label]
  end
end

class ValueView
  include OpenSSL::SSL::SocketForwarder
  def initialize(store)
    @store = store
  end

  def to_io = @store
end

store = ValueStore.new
view = ValueView.new(store)
p [view.fileno, view.closed?, view.addr, view.peeraddr, view.local_address, view.remote_address]
p [view.wait(:sample, 2), view.wait_readable, view.wait_writable(3), view.fcntl(:shape, :round)]
view.timeout = 5
view.close_on_exec = true
view.do_not_reverse_lookup = false
p [view.timeout, view.close_on_exec?, store.do_not_reverse_lookup]
p view.setsockopt(:palette, :sky, :blue)
p [view.getsockopt(:palette, :sky), view.getsockopt(:palette, :sea)]

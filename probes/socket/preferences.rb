# targets: BasicSocket.do_not_reverse_lookup BasicSocket.do_not_reverse_lookup= Socket.tcp_fast_fallback Socket.tcp_fast_fallback=
require "socket"
lookup = BasicSocket.do_not_reverse_lookup
fallback = Socket.tcp_fast_fallback
begin
  [true, false].each do |flag|
    BasicSocket.do_not_reverse_lookup = flag
    Socket.tcp_fast_fallback = !flag
    p [:settings, BasicSocket.do_not_reverse_lookup, Socket.tcp_fast_fallback]
  end
ensure
  BasicSocket.do_not_reverse_lookup = lookup
  Socket.tcp_fast_fallback = fallback
end
p [:restored, BasicSocket.do_not_reverse_lookup == lookup, Socket.tcp_fast_fallback == fallback]

# targets: Socket::ResolutionError#error_code IPSocket.original_resolv_getaddress
require "resolv-replace"
error = Socket::ResolutionError.new("unavailable")
p [error.message, error.error_code]
p IPSocket.original_resolv_getaddress("127.0.0.1")

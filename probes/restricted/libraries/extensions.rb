# targets: CoreExtensions::TCPSocketExt.prepended
require "rubygems/core_ext/tcpsocket_init"
name=Class.new
CoreExtensions::TCPSocketExt.prepended(name)
p name.ancestors.include?(CoreExtensions::TCPSocketExt::Initializer)

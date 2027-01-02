# targets: IPSocket.getaddress
require "socket"
# Integer hosts select AI_NUMERICHOST in CRuby.
p [:numeric, IPSocket.getaddress(0xc0000201), IPSocket.getaddress(0xc0000202)]

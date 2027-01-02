# targets: OpenSSL::OpenSSLError#errors OpenSSL::OpenSSLError#detailed_message
require "openssl"
e=OpenSSL::OpenSSLError.new("local")
p [e.errors,e.detailed_message(highlight:false).include?("local")]

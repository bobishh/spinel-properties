# targets: DRb::DRbTCPSocket.parse_uri DRb::DRbTCPSocket.uri_option DRb::DRbProtocol.uri_option
require "drb"
["druby://example.invalid:9001", "druby://example.invalid:9002?abc", "druby:bad"].each do |url|
  begin
    p [:parse, DRb::DRbTCPSocket.parse_uri(url), DRb::DRbTCPSocket.uri_option(url, {}), DRb::DRbProtocol.uri_option(url, auto_load: false)]
  rescue DRb::DRbBadURI => e
    p [:bad, e.class]
  end
end

# targets: Gem::GemcutterUtilities::WebauthnListener#host Gem::GemcutterUtilities::WebauthnListener::Response.for Gem::GemcutterUtilities::WebauthnListener::Response#http_response Gem::GemcutterUtilities::WebauthnListener::Response#to_s Gem::GemcutterUtilities::WebauthnListener::SocketResponder#send Gem::GemcutterUtilities::WebauthnListener#wait_for_otp_code Gem::GemcutterUtilities::WebauthnListener.listener_thread Gem::GemcutterUtilities::WebauthnPoller#host Gem::GemcutterUtilities::WebauthnPoller#options Gem::GemcutterUtilities::WebauthnPoller#poll_for_otp Gem::GemcutterUtilities::WebauthnPoller.poll_thread
require "rubygems"
require "rubygems/gemcutter_utilities"
require "rubygems/vendored_net_http"
require "stringio"
class FixtureListener
  def accept
    StringIO.new(+"GET /missing HTTP/1.1\r\n")
  end
  def close
    nil
  end
end
host = "https://example.invalid"
listener = Gem::GemcutterUtilities::WebauthnListener
handler = listener.new(host)
p handler.host
response = listener::NotFoundResponse.for(host)
p response.http_response.code, response.to_s.lines.first
stream = StringIO.new
listener::SocketResponder.new(stream).send(response)
p stream.closed?, stream.string.include?(host)
begin
  handler.wait_for_otp_code(FixtureListener.new) # outcome Gem::WebauthnVerificationError
rescue Gem::WebauthnVerificationError => error
  p error.message
end
thread = listener.listener_thread(host, FixtureListener.new)
thread.join
p thread[:error].message
fetcher = Gem::RemoteFetcher.fetcher
def fetcher.request(*args)
  Gem::Net::HTTPNotFound.new("1.1", "404", "Not Found")
end
poller = Gem::GemcutterUtilities::WebauthnPoller
client = poller.new({}, host)
p client.host, client.options
begin
  client.poll_for_otp(host + "/missing", {}) # outcome Gem::WebauthnVerificationError
rescue Gem::WebauthnVerificationError => error
  p error.message
end
thread = poller.poll_thread({}, host, host + "/missing", {})
thread.join
p thread[:error].message

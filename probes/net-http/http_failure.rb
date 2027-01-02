# targets: Net::HTTPResponse#error! Net::HTTPResponse#error_type Net::HTTPResponse#response Net::HTTPExceptions#data Net::HTTPExceptions#response
require "net/http"
r = Net::HTTPNotFound.new("1.1","404","Missing")
p [:error, r.error_type, r.response.equal?(r)]
begin
  r.error!
rescue StandardError => e
  p [:exception, e.class, e.data.equal?(r), e.response.equal?(r)]
end

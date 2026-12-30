# frozen_string_literal: true

begin
  p ["61"].pack("H*").force_encoding("UTF-8").scrub("\x80")
rescue StandardError => error
  puts error.class.name
end

s = "é".b.freeze
begin
  s << "é"
rescue StandardError => error
  p error.class
end

text = +"é"
begin
  p text.slice!("\xa9".b)&.bytes
rescue Encoding::CompatibilityError => error
  p error.class
end
p text.bytes, text.valid_encoding?

s = ["é".b].join
begin
  p s.scrub(1)
rescue => e
  p e.class
end

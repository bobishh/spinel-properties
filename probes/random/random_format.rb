# targets: Random::Formatter#alphanumeric Random::Formatter#base64 Random::Formatter#hex Random::Formatter#random_bytes Random::Formatter#random_number Random::Formatter#urlsafe_base64 Random::Formatter#uuid Random::Formatter#uuid_v4 Random::Formatter#uuid_v7
require "random/formatter"
rng = Random.new(37)
[0, 1, 8].each do |n|
  p [:binary, n, rng.random_bytes(n).bytesize, rng.hex(n).length, rng.base64(n).length, rng.urlsafe_base64(n).length]
  text = rng.alphanumeric(n)
  p [:text, text.length, text.match?(/\A[A-Za-z0-9]*\z/)]
end
p [:numbers, rng.random_number(3).between?(0, 2)]
[rng.uuid, rng.uuid_v4, rng.uuid_v7].each do |id|
  p [:id, id.size, id[14], id[19].match?(/[89ab]/)]
end
begin
  p [:invalid, rng.uuid_v7(extra_timestamp_bits: 13)]
rescue ArgumentError => e
  p [:invalid, e.class]
end

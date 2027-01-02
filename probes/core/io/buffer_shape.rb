# targets: IO::Buffer#empty? IO::Buffer#external? IO::Buffer#internal? IO::Buffer#mapped? IO::Buffer#null? IO::Buffer#private? IO::Buffer#readonly? IO::Buffer#shared? IO::Buffer#size IO::Buffer#valid? IO::Buffer#inspect IO::Buffer#to_s IO::Buffer#hexdump
[IO::Buffer.new(0), IO::Buffer.new(3), IO::Buffer.for("A\x00Z".freeze)].each do |b|
  p [:size, b.size, b.empty?, b.null?, b.valid?]
  p [:flags, b.external?, b.internal?, b.mapped?, b.private?, b.readonly?, b.shared?]
  p [:render, b.inspect.gsub(/0x[0-9a-f]+/, "ADDR"), b.to_s.gsub(/0x[0-9a-f]+/, "ADDR"), b.hexdump]
end

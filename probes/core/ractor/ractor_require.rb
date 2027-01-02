# targets: Ractor._require
feature = File.expand_path("fixture.rb")
File.write(feature, "42\n")
begin
  p [:main, Ractor._require(feature)]
rescue NoMethodError => e
  p [:main, e.class]
end
worker = Ractor.new(feature) { |path| [Ractor._require(path), Ractor._require(path)] }
p [:child, worker.value]
File.unlink(feature)

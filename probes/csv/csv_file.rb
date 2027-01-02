# targets: CSV.open CSV.foreach CSV.read CSV.readlines CSV.table CSV.filter
require "csv"
File.write("rows", "x,y\n1,2\n\n3,")
p [:read, CSV.read("rows"), CSV.readlines("rows", skip_blanks: true), CSV.table("rows").to_a]
seen = []
CSV.foreach("rows", headers: true) { |r| seen << r.fields }
p [:each, seen]
saved = nil
begin
  CSV.open("rows") do |file|
    saved = file
    raise "stop"
  end
rescue RuntimeError => e
  p [:closed, e.message, saved.closed?]
end
sink = +""
CSV.filter("a,b\nc,d", sink) { |r| r.reverse! }
p [:filter, sink]

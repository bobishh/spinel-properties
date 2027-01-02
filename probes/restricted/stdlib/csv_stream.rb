# targets: CSV#ioctl
require "csv"
require "stringio"
class RecordStream < StringIO
  def ioctl(*args)
    [:received, args]
  end
end
p CSV.new(RecordStream.new("a,b")).ioctl(4, "demo")
begin
  CSV.new("a,b").ioctl(4)
rescue NotImplementedError => e
  p e.class
end

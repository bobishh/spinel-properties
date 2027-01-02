# targets: TracePoint#raised_exception
messages=[]
t=TracePoint.new(:raise) do |point|
  next unless point.path==__FILE__
  e=point.raised_exception
  messages << [e.class,e.message]
end
t.enable do
  begin
    raise ArgumentError,"invalid"
  rescue ArgumentError
    messages << :caught
  end
end
p messages

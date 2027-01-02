MapPoint = Data.define(:x,:y)
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  key = [:x,:y,:z][n % 3]
  v = MapPoint.new(a,b)
  case f[0]
  when "data_options"
    [v.members,v.frozen?,MapPoint.new(y:b,x:a)==v]
  when "data_with"
    w=v.with(x:b)
    [v.to_h,w.to_h,w.equal?(v)]
  when "data_empty"
    [v.with.equal?(v),v.with(x:a).equal?(v)]
  when "data_project"
    [v.deconstruct,v.deconstruct_keys([:y,key]),v.deconstruct_keys(nil)]
  when "data_missing"
    MapPoint.new(x:a,key=>b).to_h
  when "data_compare"
    w=MapPoint.new(a.to_f,b)
    [v==w,v.eql?(w),v.hash==w.hash]
  end

end

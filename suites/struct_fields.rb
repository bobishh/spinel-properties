MapTuple = Struct.new(:a,:b)
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  key = [:a,:b,"b",:z][n % 4]
  v = MapTuple.new(a,b)
  case f[0]
  when "rec_members"
    [v.members,v.class.members,v.size,v.length]
  when "rec_index"
    before=v[n]
    v[n]=a
    [before,v[n],v.to_a]
  when "rec_key"
    v[key]=b
    [v[key],v.dig(key),v.to_a]
  when "rec_values"
    [v.values_at(n,0,1..3),v.values]
  when "rec_pairs"
    [v.each_pair.to_a,v.each.to_a,v.each_pair.size]
  when "rec_conversion"
    [v.to_h { |k,x| [k.to_s,x] },v.to_a]
  when "rec_match"
    [v.deconstruct,v.deconstruct_keys([:a,key]),v.deconstruct_keys(nil)]
  when "rec_equal"
    w=MapTuple.new(a.to_f,b)
    [v==w,v.eql?(w),v.hash==w.hash]
  when "rec_copy"
    w=v.dup
    w.a=b
    [v.to_a,w.to_a,w.equal?(v)]
  end

end

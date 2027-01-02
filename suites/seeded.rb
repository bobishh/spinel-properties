
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  r = Random.new(a)
  case f[0]
  when "rng_equality"
    t=Random.new(a)
    before=r==t
    r.rand
    moved=r==t
    t.rand
    [before,moved,r==t,r.seed]
  when "rng_clone"
    r.rand
    t=r.dup
    [r.bytes(n)==t.bytes(n),r.rand==t.rand]
  when "rng_integer"
    [r.rand(a..b),r.rand(a...b)]
  when "rng_limit"
    r.rand(b)
  when "rng_string"
    s=r.bytes(n)
    [s.bytesize,s.encoding.name,s.bytes]
  when "rng_float"
    r.rand(a.to_f..b.to_f)
  when "rng_array"
    v=[a,b,n,1,2,3]
    [v.shuffle(random:r),v.sample(n,random:r)]
  end

end

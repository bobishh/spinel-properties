# targets: Proc#== Proc#eql? Proc#dup Proc#clone Proc#hash Proc#to_proc
n = 1
f = proc { n += 1 }
f.freeze
[f, f.dup, f.clone, proc { n += 1 }].each do |g|
  p [:copy, f.equal?(g), f == g, f.eql?(g), g.frozen?, g.equal?(g.to_proc), g.call]
  p [:hash, f.hash == g.hash] if f.eql?(g)
end
p [:state, n, f == nil]

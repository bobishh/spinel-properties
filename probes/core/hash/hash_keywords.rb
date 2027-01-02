# targets: Hash.ruby2_keywords_hash Hash.ruby2_keywords_hash?
h = {a: [1]}
marked = Hash.ruby2_keywords_hash(h)
p [:tag, Hash.ruby2_keywords_hash?(h), Hash.ruby2_keywords_hash?(marked), marked.equal?(h)]
marked[:b] = 2
marked[:a] << 3
p [:copy, h.to_a, marked.to_a, Hash.ruby2_keywords_hash?(marked.dup)]
begin
  p [:invalid, Hash.ruby2_keywords_hash?(nil)]
rescue TypeError => e
  p [:invalid, e.class]
end

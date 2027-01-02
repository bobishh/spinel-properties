# targets: Gem::Source::Git#<=> Gem::Source::Git#== Gem::Source::Git#base_dir Gem::Source::Git#name Gem::Source::Git#need_submodules Gem::Source::Git#pretty_print Gem::Source::Git#reference Gem::Source::Git#remote Gem::Source::Git#remote= Gem::Source::Git#repository Gem::Source::Git#root_dir Gem::Source::Git#root_dir= Gem::Source::Git#download
require "rubygems"
require "pp"
s = Gem::Source::Git.allocate
s.instance_variable_set(:@name,"fixture")
s.instance_variable_set(:@reference,"release")
s.instance_variable_set(:@repository,"fixture.git")
s.instance_variable_set(:@need_submodules,false)
s.root_dir = "owned"
s.remote = false
p [:fields, s.name, s.repository, s.reference, s.remote, s.root_dir, s.base_dir, s.need_submodules]
other = s.dup
p [:same, s <=> other, s == other, s.download(nil,nil)]
q = PP.new(out = +"")
s.pretty_print(q)
q.flush
p [:display, out.include?("fixture.git")]

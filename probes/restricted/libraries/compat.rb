# targets: Object#__send Object#__send!
require "racc/grammar"
p ["abc".__send(:size),[1,2].__send!(:at,-1)]
p [:__send,:__send!].map { |name| m="abc".public_method(name); [m.owner,m.original_name,m.call(:size)] }

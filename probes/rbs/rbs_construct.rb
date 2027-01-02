# targets: RBS::Types::Function.empty RBS::Types::Variable.build RBS::Types::Variable.fresh RBS::Types::Literal.unescape_string RBS::Types::SelfTypeBindingHelper.self_type_binding_to_s
require "rbs"
require "json"
t = RBS::Parser.parse_type("String")
fn = RBS::Types::Function.empty(t)
p [:function, fn.empty?, fn.return_to_s]
p [:variables, RBS::Types::Variable.build([:A, :B]).map(&:name), RBS::Types::Variable.fresh(:X).name != RBS::Types::Variable.fresh(:X).name]
p [:escaped, RBS::Types::Literal.unescape_string(+"ab\\n", true), RBS::Types::Literal.unescape_string(+"ab\\n", false)]
p [:self, RBS::Types::SelfTypeBindingHelper.self_type_binding_to_s(t), RBS::Types::SelfTypeBindingHelper.self_type_binding_to_s(nil)]

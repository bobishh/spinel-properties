# targets: RBS::AST::TypeParam.application RBS::AST::TypeParam.normalize_args RBS::AST::TypeParam.rename RBS::AST::TypeParam.resolve_variables RBS::AST::TypeParam.subst_var RBS::AST::TypeParam.validate
require "rbs"
require "json"
params = RBS::Parser.parse_type_params("[A, B = A]")
type = RBS::Parser.parse_type("String")
RBS::AST::TypeParam.resolve_variables(params)
p [:resolved, params.map(&:to_s), RBS::AST::TypeParam.validate(params)]
p [:rename, RBS::AST::TypeParam.rename(params, new_names: [:X, :Y]).map(&:to_s)]
p [:subst, RBS::AST::TypeParam.subst_var(Set[:A], RBS::Parser.parse_type("A")).class]
p [:apply, RBS::AST::TypeParam.application(params, [type]).mapping.transform_values(&:to_s)]
p [:normalize, RBS::AST::TypeParam.normalize_args(params, [type]).map(&:to_s), RBS::AST::TypeParam.normalize_args([], [])]

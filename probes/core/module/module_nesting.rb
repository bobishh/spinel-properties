# targets: Module.constants Module.nesting
module NestRoot
  OuterToken = 0
  module NestInner
    InnerToken = 1
    p [:scope, Module.nesting, [:OuterToken, :InnerToken] & Module.constants]
  end
end
p [:outer, Module.nesting, [:OuterToken, :InnerToken] & Module.constants]

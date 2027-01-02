# targets: Module#refinements Module.used_modules Module.used_refinements Refinement#target
class RefinedToken
  def code
    1
  end
end
module TokenRefinement
  refine RefinedToken do
    def code
      super + 1
    end
  end
end
r = TokenRefinement.refinements.first
p [:before, r.target, RefinedToken.new.code, Module.used_modules.include?(TokenRefinement), Module.used_refinements.include?(r)]
using TokenRefinement
p [:after, RefinedToken.new.code, Module.used_modules.include?(TokenRefinement), Module.used_refinements.include?(r)]

# targets: Gem::SpecificationPolicy#packaging= Gem::SpecificationPolicy#packaging Gem::SpecificationPolicy#validate_required! Gem::SpecificationPolicy#validate_required_metadata! Gem::SpecificationPolicy#validate_dependencies Gem::SpecificationPolicy#validate_duplicate_dependencies Gem::SpecificationPolicy#validate_for_resolution Gem::SpecificationPolicy#validate_metadata Gem::SpecificationPolicy#validate_required_ruby_version Gem::SpecificationPolicy#validate_permissions Gem::SpecificationPolicy#validate_optional Gem::SpecificationPolicy#validate Gem::Licenses.match? Gem::Licenses.deprecated_license_id? Gem::Licenses.deprecated_exception_id? Gem::Licenses.suggestions Gem::Validator::ErrorData.new Gem::Validator::ErrorData#path= Gem::Validator::ErrorData#problem= Gem::Validator::ErrorData.members Gem::Validator::ErrorData.keyword_init? Gem::Validator::ErrorData.inspect Gem::Validator::ErrorData#path Gem::Validator::ErrorData#problem Gem::Validator::ErrorData.[] Gem::Validator::ErrorData#<=> Gem::GemspecHelpers#find_gemspec
require "rubygems"
require "rubygems/specification_policy"
require "rubygems/util/licenses"
require "rubygems/validator"
require "rubygems/gemspec_helpers"
File.write("sample.rb","module Sample; end\n")
spec = Gem::Specification.new("fixture","1.2.3")
spec.summary = "A validation fixture"
spec.description = "Local gem for metadata validation"
spec.authors = ["Example"]
spec.license = "MIT"
spec.homepage = "https://example.invalid"
spec.files = ["sample.rb"]
spec.required_ruby_version = ">= 3"
policy = Gem::SpecificationPolicy.new(spec)
policy.packaging = false
p policy.packaging
policy.validate_required!
policy.validate_required_metadata!
policy.validate_dependencies
policy.validate_duplicate_dependencies
policy.validate_for_resolution
policy.validate_metadata
policy.validate_required_ruby_version
policy.validate_permissions
policy.validate_optional(false)
policy.validate
p spec.full_name
spec.metadata = {"bad"=>12}
begin
  policy.validate_metadata
rescue Gem::InvalidSpecificationException => ex
  p ex.class.name
end
p Gem::Licenses.match?("MIT"),Gem::Licenses.match?("invalid"),Gem::Licenses.deprecated_license_id?("GPL-2.0")
p Gem::Licenses.deprecated_exception_id?("MIT WITH Nokia-Qt-exception-1.1"),Gem::Licenses.suggestions("Apach-2.0")
err = Gem::Validator::ErrorData
data = err.new("lib/a","missing")
data.path = "lib/b"
data.problem = "extra"
p err.members,err.keyword_init?,err.inspect,data.path,data.problem,data <=> err["lib/c","missing"]
finder = Object.new.extend(Gem::GemspecHelpers)
p finder.find_gemspec
File.write("fixture.gemspec",'Gem::Specification.new("fixture","1.2.3")')
p finder.find_gemspec

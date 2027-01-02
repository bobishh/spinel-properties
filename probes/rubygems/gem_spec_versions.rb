# targets: Gem::Specification#specification_version= Gem::Specification#specification_version Gem::Specification#installed_by_version= Gem::Specification#installed_by_version Gem::Specification#platform= Gem::Specification#platform Gem::Specification#original_platform= Gem::Specification#original_platform Gem::Specification#rubygems_version= Gem::Specification#rubygems_version Gem::Specification#requirements= Gem::Specification#requirements Gem::Specification#required_ruby_version= Gem::Specification#required_ruby_version Gem::Specification#required_rubygems_version= Gem::Specification#required_rubygems_version Gem::Specification#signing_key= Gem::Specification#signing_key Gem::Specification#cert_chain= Gem::Specification#cert_chain
require "rubygems"
s = Gem::Specification.new("sample","1.0")
s.date = "2001-01-01"
s.specification_version = 4
p [:specification_version, s.specification_version]
s.installed_by_version = "3.5"
p [:installed_by_version, s.installed_by_version]
s.platform = "x86_64-linux"
p [:platform, s.platform.to_s]
s.original_platform = "i386-linux"
p [:original_platform, s.original_platform]
s.rubygems_version = "3.5.2"
p [:rubygems_version, s.rubygems_version]
s.requirements = ["tool v2"]
p [:requirements, s.requirements]
s.required_ruby_version = ">= 2.7"
p [:required_ruby_version, s.required_ruby_version.to_s]
s.required_rubygems_version = "~> 3.4"
p [:required_rubygems_version, s.required_rubygems_version.to_s]
s.signing_key = nil
p [:signing_key, s.signing_key]
s.cert_chain = []
p [:cert_chain, s.cert_chain]

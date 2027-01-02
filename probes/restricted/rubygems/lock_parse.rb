# targets: Gem::RequestSet::Lockfile::Tokenizer.from_file Gem::RequestSet::Lockfile::Tokenizer#empty? Gem::RequestSet::Lockfile::Tokenizer#to_a Gem::RequestSet::Lockfile::Tokenizer#token_pos Gem::RequestSet::Lockfile::Tokenizer#next_token Gem::RequestSet::Lockfile::Tokenizer::Token#type Gem::RequestSet::Lockfile::Tokenizer::Token#value Gem::RequestSet::Lockfile::Tokenizer::Token#column Gem::RequestSet::Lockfile::Tokenizer::Token#line Gem::RequestSet::Lockfile::Tokenizer#unshift Gem::RequestSet::Lockfile::Tokenizer#peek Gem::RequestSet::Lockfile::Tokenizer#shift Gem::RequestSet::Lockfile::Tokenizer#skip Gem::RequestSet::Lockfile::Tokenizer::Token.new Gem::RequestSet::Lockfile::Tokenizer::Token#type= Gem::RequestSet::Lockfile::Tokenizer::Token#value= Gem::RequestSet::Lockfile::Tokenizer::Token#column= Gem::RequestSet::Lockfile::Tokenizer::Token#line= Gem::RequestSet::Lockfile::Tokenizer::Token.members Gem::RequestSet::Lockfile::Tokenizer::Token.keyword_init? Gem::RequestSet::Lockfile::Tokenizer::Token.inspect Gem::RequestSet::Lockfile::Tokenizer::Token.[] Gem::RequestSet::Lockfile::Tokenizer#make_parser Gem::RequestSet::Lockfile::Parser#parse Gem::RequestSet#sets Gem::RequestSet#dependencies Gem::RequestSet::Lockfile::Parser#parse_GEM Gem::RequestSet::Lockfile::Parser#parse_GIT Gem::RequestSet::Lockfile::Parser#parse_PATH Gem::RequestSet::Lockfile::Parser#parse_PLATFORMS Gem::RequestSet::Lockfile::Parser#parse_DEPENDENCIES Gem::RequestSet::Lockfile::Parser#parse_dependency Gem::RequestSet::Lockfile::Parser#get Gem::RequestSet::Lockfile::ParseError#path Gem::RequestSet::Lockfile::ParseError#line Gem::RequestSet::Lockfile::ParseError#column
require "rubygems"
require "rubygems/request_set"
require "rubygems/vendor/uri/lib/uri"
require "rubygems/resolver"
file = "sample.lock"
File.write("fixture.gemspec",'Gem::Specification.new("fixture","1.2")')
gem_block = "  remote: https://example.invalid/\n  specs:\n    app (1.2)\n      lib (>= 1)\n    lib (2)\n"
git_block = "  remote: https://example.invalid/sample.git\n  revision: 123abc\n  specs:\n    git_sample (1.0)\n"
path_block = "  remote: .\n  specs:\n    fixture (1.2)\n"
platforms_block = "  ruby\n"
dependencies_block = "  app (~> 1.2)\n"
File.write(file,"GEM\n#{gem_block}\nGIT\n#{git_block}\nPATH\n#{path_block}\nPLATFORMS\n#{platforms_block}\nDEPENDENCIES\n#{dependencies_block}")
token = Gem::RequestSet::Lockfile::Tokenizer
t = token.from_file(file)
p t.empty?,t.to_a.first,t.token_pos(20)
first = t.next_token
p first.type,first.value,first.column,first.line
t.unshift(first)
p t.peek == first,t.shift == first
t.skip(:newline)
p t.peek.type
tok = token::Token.new
tok.type = :text
tok.value = "sample"
tok.column = 4
tok.line = 3
p token::Token.members,token::Token.keyword_init?,token::Token.inspect,tok == token::Token[:text,"sample",4,3]
set = Gem::RequestSet.new
platforms = []
parser = token.from_file(file).make_parser(set,platforms)
parser.parse
p set.sets.map { |s| s.class.name },set.dependencies.map(&:to_s),platforms
second = Gem::RequestSet.new
token.new(gem_block).make_parser(second,[]).parse_GEM
token.new(git_block).make_parser(second,[]).parse_GIT
token.new(path_block).make_parser(second,[]).parse_PATH
token.new(platforms_block).make_parser(second,platforms).parse_PLATFORMS
token.new(dependencies_block).make_parser(second,[]).parse_DEPENDENCIES
p token.new("  1.2\n").make_parser(second,[]).parse_dependency("fixture",">=").to_s
p second.sets.size,second.dependencies.map(&:to_s),platforms
p token.new("GEM\n").make_parser(second,[]).get(:section).value
begin
  token.from_file(file).make_parser(second,[]).get(:text)
rescue Gem::RequestSet::Lockfile::ParseError => ex
  p ex.path,ex.line,ex.column
end

# targets: Psych::Parser::Mark#index Psych::Parser::Mark#line Psych::Parser::Mark#column Psych::Parser::Mark#index= Psych::Parser::Mark#line= Psych::Parser::Mark#column= RDoc::Markup::Rule#weight RDoc::Markup::Rule#weight=
require "rubygems"
require "psych"
require "rdoc"
require "rdoc/markup"
require "rdoc/markup/rule"
point = Psych::Parser::Mark.new(0, 0, 0)
p [point.index, point.line, point.column]
point.index = 17
point.line = 2
point.column = 3
p [point.index, point.line, point.column]
rule = RDoc::Markup::Rule.new(1)
p rule.weight
rule.weight = 3
p rule.weight

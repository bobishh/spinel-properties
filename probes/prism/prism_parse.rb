# targets: Prism.parse Prism.parse_failure? Prism.parse_success? Prism.scope Prism::Scope#locals Prism::Scope#forwarding Prism::ParseResult#deconstruct_keys Prism::ParseResult#errors_format Prism::ParseResult#value Prism::Result#deconstruct_keys Prism::Result#encoding Prism::Result#errors Prism::Result#failure? Prism::Result#source Prism::Result#success? Prism::Result#warnings Prism::ParseWarning#deconstruct_keys Prism::ParseWarning#inspect Prism::ParseWarning#level Prism::ParseWarning#location Prism::ParseWarning#message Prism::ParseWarning#type
require "prism"
["", "v = 1", "v + 2", "def f("].each do |code|
  r = Prism.parse(code)
  p [:status, code, r.success?, r.failure?, Prism.parse_success?(code), Prism.parse_failure?(code)]
  p [:tree, r.value.type, r.source.source, r.encoding.name, r.deconstruct_keys(nil).keys]
  p [:errors, r.errors.map(&:type), r.errors_format]
  r.warnings.each do |w|
    p [:warning, w.type, w.level, w.message, w.location.slice, w.inspect, w.deconstruct_keys(nil).keys]
  end
end
scope = Prism.scope(locals: [:v], forwarding: [:*])
r = Prism.parse("v", scopes: [scope])
p [:scope, scope.locals, scope.forwarding, r.value.statements.body.first.type]
base = Prism::Result.new(r.comments, r.magic_comments, r.data_loc, r.errors, r.warnings, r.source)
p [:base, base.deconstruct_keys(nil).keys]

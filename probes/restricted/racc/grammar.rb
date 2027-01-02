# targets: Racc::Grammar#[] Racc::Grammar#add Racc::Grammar#added? Racc::Grammar#declare_precedence Racc::Grammar#dfa Racc::Grammar#each Racc::Grammar#each_index Racc::Grammar#each_nonterminal Racc::Grammar#each_rule Racc::Grammar#each_symbol Racc::Grammar#each_terminal Racc::Grammar#each_useless_nonterminal Racc::Grammar#each_useless_rule Racc::Grammar#each_with_index Racc::Grammar#end_precedence_declaration Racc::Grammar#error_on_expect_mismatch Racc::Grammar#error_on_expect_mismatch= Racc::Grammar#init Racc::Grammar#intern Racc::Grammar#n_expected_srconflicts Racc::Grammar#n_expected_srconflicts= Racc::Grammar#n_useless_nonterminals Racc::Grammar#n_useless_rules Racc::Grammar#nfa Racc::Grammar#nonterminal_base Racc::Grammar#parser_class Racc::Grammar#size Racc::Grammar#start Racc::Grammar#start_symbol= Racc::Grammar#state_transition_table Racc::Grammar#states Racc::Grammar#symbols Racc::Grammar#symboltable Racc::Grammar#to_s Racc::Grammar#useless_nonterminal_exist? Racc::Grammar#useless_rule_exist? Racc::Grammar#write_log Racc::Grammar::DefinitionEnv#_ Racc::Grammar::DefinitionEnv#_add Racc::Grammar::DefinitionEnv#_added? Racc::Grammar::DefinitionEnv#_delayed_add Racc::Grammar::DefinitionEnv#_intern Racc::Grammar::DefinitionEnv#action Racc::Grammar::DefinitionEnv#flush_delayed Racc::Grammar::DefinitionEnv#grammar Racc::Grammar::DefinitionEnv#many Racc::Grammar::DefinitionEnv#many1 Racc::Grammar::DefinitionEnv#method_missing Racc::Grammar::DefinitionEnv#null Racc::Grammar::DefinitionEnv#option Racc::Grammar::DefinitionEnv#precedence_table Racc::Grammar::DefinitionEnv#separated_by Racc::Grammar::DefinitionEnv#separated_by1 Racc::Grammar::DefinitionEnv#seq Racc::Grammar::PrecedenceDefinitionEnv#higher Racc::Grammar::PrecedenceDefinitionEnv#left Racc::Grammar::PrecedenceDefinitionEnv#lower Racc::Grammar::PrecedenceDefinitionEnv#nonassoc Racc::Grammar::PrecedenceDefinitionEnv#reverse Racc::Grammar::PrecedenceDefinitionEnv#right Racc::ISet#[] Racc::ISet#[]= Racc::ISet#add Racc::ISet#clear Racc::ISet#delete Racc::ISet#dup Racc::ISet#each Racc::ISet#empty? Racc::ISet#include? Racc::ISet#inspect Racc::ISet#key? Racc::ISet#set Racc::ISet#size Racc::ISet#to_a Racc::ISet#to_s Racc::ISet#update Racc::ISet#update_a Racc::LocationPointer#== Racc::LocationPointer#before Racc::LocationPointer#dereference Racc::LocationPointer#eql? Racc::LocationPointer#hash Racc::LocationPointer#head? Racc::LocationPointer#ident Racc::LocationPointer#increment Racc::LocationPointer#index Racc::LocationPointer#inspect Racc::LocationPointer#next Racc::LocationPointer#reduce Racc::LocationPointer#reduce? Racc::LocationPointer#rule Racc::LocationPointer#symbol Racc::LocationPointer#to_s Racc::Rule#== Racc::Rule#[] Racc::Rule#accept? Racc::Rule#action Racc::Rule#each Racc::Rule#each_rule Racc::Rule#empty? Racc::Rule#hash Racc::Rule#hash= Racc::Rule#ident Racc::Rule#ident= Racc::Rule#inspect Racc::Rule#null= Racc::Rule#nullable? Racc::Rule#precedence Racc::Rule#precedence= Racc::Rule#ptrs Racc::Rule#replace Racc::Rule#rule Racc::Rule#size Racc::Rule#specified_prec Racc::Rule#specified_prec= Racc::Rule#symbols Racc::Rule#target Racc::Rule#target= Racc::Rule#to_s Racc::Rule#useless= Racc::Rule#useless? Racc::Rule#| Racc::StateTransitionTable#shift_n Racc::States#size Racc::Sym#assoc Racc::Sym#assoc= Racc::Sym#dummy? Racc::Sym#expand Racc::Sym#expand= Racc::Sym#hash Racc::Sym#heads Racc::Sym#ident Racc::Sym#ident= Racc::Sym#inspect Racc::Sym#locate Racc::Sym#nonterminal? Racc::Sym#null= Racc::Sym#nullable? Racc::Sym#precedence Racc::Sym#precedence= Racc::Sym#rule Racc::Sym#self_null? Racc::Sym#serialize Racc::Sym#serialized= Racc::Sym#should_terminal Racc::Sym#should_terminal? Racc::Sym#snull= Racc::Sym#string_symbol? Racc::Sym#term= Racc::Sym#terminal? Racc::Sym#to_s Racc::Sym#useless= Racc::Sym#useless? Racc::Sym#value Racc::Sym#| Racc::Sym.once_writer Racc::SymbolTable#[] Racc::SymbolTable#anchor Racc::SymbolTable#delete Racc::SymbolTable#dummy Racc::SymbolTable#each Racc::SymbolTable#each_nonterminal Racc::SymbolTable#each_terminal Racc::SymbolTable#error Racc::SymbolTable#fix Racc::SymbolTable#intern Racc::SymbolTable#nonterminals Racc::SymbolTable#nt_base Racc::SymbolTable#nt_max Racc::SymbolTable#symbols Racc::SymbolTable#terminals Racc::SymbolTable#to_a Racc::UserAction#empty? Racc::UserAction.proc
require "rubygems"
require "racc/grammarfileparser"
require "racc/logfilegenerator"
include Racc
env = Grammar::DefinitionEnv.new
env.precedence_table do
  higher
  right :EXP
  left :PLUS
  nonassoc :EQUAL
  lower
  p reverse
end
env.root = env.seq(env.many(:A), env.many1(:B), env.option(:C), env.action { 4 }, env._ { 3 }, env.separated_by(",", :D), env.separated_by1(":", :E)) | env.null
sym = env._intern(:root)
p env._added?(sym).target.to_s
env._add(env._intern(:extra),env.seq(:F))
env.method_missing(:unused=,env.seq(:Z))
last = env.seq(:Q)
last.target = env._intern(:unreachable)
env._delayed_add(last)
env.flush_delayed
p env.grammar.size
g = Grammar.new
start = g.intern(:expr)
plus = g.intern("+")
num = g.intern(:NUMBER)
g.start_symbol = start
g.declare_precedence(:Left,[plus])
g.end_precedence_declaration(false)
g.n_expected_srconflicts = 0
g.error_on_expect_mismatch = true
r = num.rule
r.target = start
g.add(r)
sum = Rule.new(start,[start,plus,start],UserAction.proc { |a,op,b| a+b })
sum.specified_prec = plus
g.add(sum)
g.init
p [g.to_s,g.added?(start).target.value,g.size,g.nonterminal_base,g.symbols.size,g.start.value,g.n_expected_srconflicts,g.error_on_expect_mismatch]
p [g.each.count,g.each_index.to_a,g.each_with_index.count,g.each_rule.count,g.each_symbol.count,g.each_terminal.count,g.each_nonterminal.count]
p [g.nfa.size,g.dfa.size,g.states.size,g.state_transition_table.shift_n,g.parser_class.superclass.name]
p [g.useless_nonterminal_exist?,g.n_useless_nonterminals,g.each_useless_nonterminal.count,g.useless_rule_exist?,g.n_useless_rules,g.each_useless_rule.count]
g.write_log("expr.output")
p File.read("expr.output").include?("Grammar")
tbl = g.symboltable
p [tbl.anchor.to_s,tbl.dummy.to_s,tbl.error.to_s,tbl.nt_base,tbl.nt_max,tbl.to_a.size,tbl.symbols.size,tbl[1].value,tbl.each.count,tbl.each_terminal.count,tbl.each_nonterminal.count,tbl.terminals.size,tbl.nonterminals.size]
tmp = SymbolTable.new
unused = tmp.intern(:unused)
tmp.delete(unused)
tmp.fix
p tmp.symbols.size
tbl.each do |s|
  p [s.ident,s.value,s.hash,s.terminal?,s.nonterminal?,s.dummy?,s.string_symbol?,s.serialize,s.should_terminal?,s.nullable?,s.self_null?,s.useless?,s.precedence,s.assoc,s.to_s,s.inspect,s.heads.size,s.locate.size,s.expand&.to_a&.size]
end
class ExtraSymbol < Sym
  once_writer :example
end
fresh = ExtraSymbol.new("unit",false)
fresh.ident = 13
fresh.term = true
fresh.should_terminal
fresh.serialized = "UNIT"
fresh.snull = false
fresh.null = false
fresh.expand = []
fresh.useless = false
fresh.assoc = :Left
fresh.precedence = 1
fresh.example = 3
p [fresh.should_terminal?, fresh.serialize, fresh.inspect, fresh.assoc, fresh.precedence]
alt = fresh | num
alt = alt | plus
alt.each_rule { |item| p item.symbols.map(&:to_s) }
alt.replace(fresh,plus)
alt.ident = 12
alt.hash = 17
alt.null = false
alt.useless = false
alt.precedence = plus
p alt.rule.target.to_s
p env.null.accept?
g.each do |rule|
  p [rule == g[0],rule[0].to_s,rule.action.empty?,rule.size,rule.each.count,rule.empty?,rule.ident,rule.hash,rule.inspect,rule.to_s,rule.nullable?,rule.useless?,rule.precedence.to_s,rule.specified_prec.to_s]
  rule.ptrs.each do |ptr|
    p [ptr.head?,ptr.ident,ptr.hash,ptr.reduce,ptr.reduce?,ptr.index,ptr.symbol.to_s,ptr.dereference.to_s,ptr.rule.ident,ptr.to_s,ptr.inspect,ptr.eql?(ptr),ptr == ptr]
    p [ptr.next.index,ptr.increment.before(1).index] unless ptr.reduce?
  end
end
set=ISet.new
set.add(num)
set[start] = start
copy = set.dup
copy.delete(num)
set.update(copy)
set.update_a([plus])
p [set[plus].value,set.include?(num).value,set.key?(start).value,set.to_s,set.inspect,set.set.size,set.each.count,set.to_a.size]
begin
  p set.size # outcome: no_method_error
rescue NoMethodError => e
  raise unless e.name == :nitems
  p e.name
end
set.clear
begin
  p set.empty? # outcome: no_method_error
rescue NoMethodError => e
  raise unless e.name == :nitems
  p e.name
end

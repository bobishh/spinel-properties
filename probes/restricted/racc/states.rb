# targets: Racc::Accept#inspect Racc::ActionTable#accept Racc::ActionTable#each_reduce Racc::ActionTable#each_shift Racc::ActionTable#error Racc::ActionTable#init Racc::ActionTable#reduce Racc::ActionTable#reduce_n Racc::ActionTable#shift Racc::ActionTable#shift_n Racc::Error#inspect Racc::Goto#from_state Racc::Goto#ident Racc::Goto#inspect Racc::Goto#symbol Racc::Goto#to_state Racc::Grammar.define Racc::Item#each_la Racc::Item#la Racc::Item#rule Racc::LogFileGenerator#action_out Racc::LogFileGenerator#outact Racc::LogFileGenerator#output Racc::LogFileGenerator#output_conflict Racc::LogFileGenerator#output_rule Racc::LogFileGenerator#output_state Racc::LogFileGenerator#output_token Racc::LogFileGenerator#output_useless Racc::LogFileGenerator#outrrconf Racc::LogFileGenerator#outsrconf Racc::LogFileGenerator#pointer_out Racc::LogFileGenerator#symbol_locations Racc::ParserClassGenerator#generate Racc::RRconflict#high_prec Racc::RRconflict#low_prec Racc::RRconflict#stateid Racc::RRconflict#to_s Racc::RRconflict#token Racc::Reduce#decref Racc::Reduce#incref Racc::Reduce#inspect Racc::Reduce#refn Racc::Reduce#rule Racc::Reduce#ruleid Racc::Rule#prec Racc::SRconflict#reduce Racc::SRconflict#shift Racc::SRconflict#stateid Racc::SRconflict#to_s Racc::Shift#goto_id Racc::Shift#goto_state Racc::Shift#inspect Racc::State#== Racc::State#action Racc::State#check_la Racc::State#closure Racc::State#conflict? Racc::State#core Racc::State#defact Racc::State#defact= Racc::State#eql? Racc::State#goto_table Racc::State#gotos Racc::State#hash Racc::State#ident Racc::State#inspect Racc::State#la= Racc::State#make_closure Racc::State#n_rrconflicts Racc::State#n_srconflicts Racc::State#ritems Racc::State#rr_conflict Racc::State#rrconf Racc::State#rruleid Racc::State#rrules Racc::State#sr_conflict Racc::State#srconf Racc::State#stateid Racc::State#stokens Racc::State#to_s Racc::StateTransitionTable#action_check Racc::StateTransitionTable#action_check= Racc::StateTransitionTable#action_default Racc::StateTransitionTable#action_default= Racc::StateTransitionTable#action_pointer Racc::StateTransitionTable#action_pointer= Racc::StateTransitionTable#action_table Racc::StateTransitionTable#action_table= Racc::StateTransitionTable#debug_parser Racc::StateTransitionTable#debug_parser= Racc::StateTransitionTable#goto_check Racc::StateTransitionTable#goto_check= Racc::StateTransitionTable#goto_default Racc::StateTransitionTable#goto_default= Racc::StateTransitionTable#goto_pointer Racc::StateTransitionTable#goto_pointer= Racc::StateTransitionTable#goto_table Racc::StateTransitionTable#goto_table= Racc::StateTransitionTable#grammar Racc::StateTransitionTable#nt_base Racc::StateTransitionTable#nt_base= Racc::StateTransitionTable#parser_class Racc::StateTransitionTable#reduce_n Racc::StateTransitionTable#reduce_n= Racc::StateTransitionTable#reduce_table Racc::StateTransitionTable#reduce_table= Racc::StateTransitionTable#shift_n= Racc::StateTransitionTable#states Racc::StateTransitionTable#token_table Racc::StateTransitionTable#token_table= Racc::StateTransitionTable#token_to_s_table Racc::StateTransitionTable#token_to_s_table= Racc::StateTransitionTable#token_value_table Racc::StateTransitionTable#use_result_var Racc::StateTransitionTable#use_result_var= Racc::StateTransitionTable.[] Racc::StateTransitionTable.generate Racc::StateTransitionTable.inspect Racc::StateTransitionTable.keyword_init? Racc::StateTransitionTable.members Racc::StateTransitionTable.new Racc::StateTransitionTableGenerator#act2actid Racc::StateTransitionTableGenerator#addent Racc::StateTransitionTableGenerator#gen_action_tables Racc::StateTransitionTableGenerator#gen_goto_tables Racc::StateTransitionTableGenerator#generate Racc::StateTransitionTableGenerator#mkmapexp Racc::StateTransitionTableGenerator#reduce_table Racc::StateTransitionTableGenerator#set_table Racc::StateTransitionTableGenerator#token_table Racc::States#[] Racc::States#actions Racc::States#dfa Racc::States#each Racc::States#each_index Racc::States#each_state Racc::States#grammar Racc::States#inspect Racc::States#n_rrconflicts Racc::States#n_srconflicts Racc::States#nfa Racc::States#nt_base Racc::States#reduce_n Racc::States#rrconflict_exist? Racc::States#shift_n Racc::States#should_error_on_expect_mismatch? Racc::States#should_report_srconflict? Racc::States#srconflict_exist? Racc::States#state_transition_table Racc::States#to_s
require "rubygems"
require "racc/grammarfileparser"
require "racc/logfilegenerator"
include Racc
g = Grammar.define do
  self.expr = seq(:expr, "+", :expr).prec("+") | seq(:NUMBER) | seq(:other)
  self.other = seq(:NUMBER)
end
states = g.states
p [states.nfa.size,states.dfa.size,states.inspect,states.to_s,states.grammar.equal?(g),states.actions.class.name]
p [states.each.count,states.each_state.count,states.each_index.to_a,states.shift_n,states.reduce_n,states.state_transition_table.nt_base]
p [states.rrconflict_exist?,states.srconflict_exist?,states.n_rrconflicts,states.n_srconflicts,states.should_error_on_expect_mismatch?,states.should_report_srconflict?]
begin
  p states.nt_base # outcome: no_method_error
rescue NoMethodError => e
  raise unless e.name == :nt_base
  p e.name
end
actions = ActionTable.new(g,states)
actions.init
p [actions.accept.inspect,actions.error.inspect,actions.shift_n,actions.reduce_n,actions.each_reduce.count,actions.each_shift.count]
shift = actions.shift(states[1])
reduce = actions.reduce(g[1])
p [shift.goto_id,shift.goto_state.inspect,shift.inspect,reduce.rule.ident,reduce.ruleid,reduce.inspect,reduce.refn]
reduce.incref
reduce.decref
p reduce.refn
logger = LogFileGenerator.new(states)
buf = StringIO.new
logger.output(buf)
logger.output_conflict(buf)
logger.output_rule(buf)
logger.output_useless(buf)
logger.output_state(buf)
logger.output_token(buf)
states.each do |st|
  p [st.ident,st.hash,st.stateid,st.inspect,st.to_s,st == states[0],st.eql?(states[0]),st.action.size,st.defact.inspect,st.goto_table.size]
  p [st.stokens.size,st.conflict?,st.rrules.size,st.n_srconflicts,st.n_rrconflicts,st.closure == st.make_closure(st.core)]
  logger.action_out(buf,st)
  logger.outact(buf,"$default",st.defact)
  st.core.each { |ptr| logger.pointer_out(buf,ptr) }
  p logger.symbol_locations(st.closure)
  st.gotos.each_value { |edge| p [edge.ident,edge.from_state.ident,edge.to_state.ident,edge.symbol.to_s,edge.inspect] }
  st.ritems&.each do |item|
    p [item.la, item.rule.ident, st.rruleid(item.rule)]
    item.each_la(g.symboltable) { |token| p token.to_s }
  end
end
test = State.new(30,states[0].core)
test.check_la([])
test.la = []
test.defact = actions.error
test.rr_conflict(g[1],g[2],g.start)
test.sr_conflict(g.start, g[1])
rr = test.rrconf.values.first
sr = test.srconf.values.first
logger.outrrconf(buf,rr)
logger.outsrconf(buf,sr)
p [rr[0].high_prec.ident,rr[0].low_prec.ident,rr[0].stateid,rr[0].token.to_s,rr[0].to_s]
c = SRconflict.new(20,g.start,reduce)
p [c.stateid,c.shift.to_s,c.reduce.inspect,c.to_s,buf.size]
type = StateTransitionTable
p [type.inspect,type.keyword_init?,type.members]
p [type.new(states).states.size,type[states].grammar.size]
t = type.generate(states)
copy = type.new(states)
type.members.each do |key|
  value = t.public_send(key)
  copy.public_send("#{key}=",value)
  raise unless copy.public_send(key) == value
  p [key, value.class.name]
end
p [t.parser_class.superclass.name,t.token_value_table,ParserClassGenerator.new(states).generate.superclass.name]
gen = StateTransitionTableGenerator.new(states)
p [gen.generate == copy,gen.reduce_table(g).size,gen.token_table(g).size,gen.act2actid(shift),gen.mkmapexp([1,nil,2]).source]
gen.gen_action_tables(copy,states)
gen.gen_goto_tables(copy,g)
entries, ptr, table, check = [], [], [], []
gen.addent(entries,[nil,3,nil,5],1,ptr)
gen.set_table(entries,[],table,check,ptr)
p [table,check,ptr]

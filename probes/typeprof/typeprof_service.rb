# targets: TypeProf::Core::Service#genv TypeProf::Core::Service#load_rbs_declarations TypeProf::Core::Service#update_rb_file TypeProf::Core::Service#dump_declarations TypeProf::Core::Service#definitions TypeProf::Core::Service#type_definitions TypeProf::Core::Service#hover TypeProf::Core::Service#references TypeProf::Core::Service#rename TypeProf::Core::Service#code_lens TypeProf::Core::Service#completion TypeProf::Core::Service#get_method_sig TypeProf::Core::Service#update_rbs_file TypeProf::Core::Service#process_diagnostic_paths TypeProf::Core::Service#diagnostics TypeProf::Core::Service#update_file TypeProf::Core::Service#reset!
require "typeprof"
service = TypeProf::Core::Service.new(output_parameter_names: false)
p [:core,service.genv.class,service.load_rbs_declarations(nil).declarations.empty?]
path = "demo.rb"
source = "class Box\n def item(x)\n  x\n end\nend\nBox.new.item(1)\n"
service.update_rb_file(path, source)
p [:inferred, service.dump_declarations(path)]
call = TypeProf::CodePosition.new(6,9)
name = TypeProf::CodePosition.new(2,6)
p [:navigation,service.definitions(path,call),service.type_definitions(path,call)&.size, service.hover(path,call)]
p [:references,service.references(path,name),service.rename(path,name)]
service.code_lens(path) { |span,hint| p [:lens, span,hint] }
service.completion(path,".",TypeProf::CodePosition.new(6,6)) { |mid,sig| p [:completion,mid,sig] if mid == :item }
begin
  p [:signature,service.get_method_sig([:Box],false,:item)]
rescue ArgumentError => e
  p [:signature,e.class]
end
service.update_rbs_file("demo.rbs","class Box\n def item: (String) -> String\nend")
service.process_diagnostic_paths { |file| p [:modified,file] if file==path; true }
service.diagnostics(path) { |d| p [:message,d.to_lsp] }
service.update_file(path,source.sub("item(1)","item('ok')"))
p [:updated,service.hover(path,call)]
service.diagnostics(path) { |d| p [:after,d.to_lsp] }
service.reset!
p [:reset, service.definitions(path,call)]

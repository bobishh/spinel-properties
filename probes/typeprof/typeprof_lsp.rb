# targets: TypeProf::LSP::Writer#write TypeProf::LSP::Message.inherited TypeProf::LSP::Message.build_table TypeProf::LSP::Message.find TypeProf::LSP::Server#run TypeProf::LSP::Server#add_workspaces TypeProf::LSP::Server#path_to_uri TypeProf::LSP::Server#uri_to_path TypeProf::LSP::Server#target_path? TypeProf::LSP::Server#each_core TypeProf::LSP::Server#aggregate_each_core TypeProf::LSP::Server#update_file TypeProf::LSP::Server#definitions TypeProf::LSP::Server#type_definitions TypeProf::LSP::Server#references TypeProf::LSP::Server#hover TypeProf::LSP::Server#rename TypeProf::LSP::Server#code_lens TypeProf::LSP::Server#completion TypeProf::LSP::Server#signature_enabled= TypeProf::LSP::Server#publish_updated_diagnostics TypeProf::LSP::Server#send_request TypeProf::LSP::Server#send_notification TypeProf::LSP::Server#send_response TypeProf::LSP::Server#cancel_request TypeProf::LSP::Message#run TypeProf::LSP::Message#log TypeProf::LSP::Message#notify TypeProf::LSP::Message#respond TypeProf::LSP::Message#respond_error TypeProf::LSP::Message::Initialize#run TypeProf::LSP::Server#open_texts TypeProf::LSP::Server#signature_enabled TypeProf::LSP::Message::Initialized#run TypeProf::LSP::Message::CancelRequest#run TypeProf::LSP::Message::TextDocument::DidOpen#run TypeProf::LSP::Message::TextDocument::DidChange#run TypeProf::LSP::Message::TextDocument::Definition#run TypeProf::LSP::Message::TextDocument::TypeDefinition#run TypeProf::LSP::Message::TextDocument::References#run TypeProf::LSP::Message::TextDocument::Hover#run TypeProf::LSP::Message::TextDocument::CodeLens#run TypeProf::LSP::Message::TextDocument::Completion#run TypeProf::LSP::Message::TextDocument::Rename#run TypeProf::LSP::Message::TextDocument::DidClose#run TypeProf::LSP::Message::Workspace::ExecuteCommand#run TypeProf::LSP::Message::Shutdown#run TypeProf::LSP::Message::Exit#run TypeProf::LSP::Server#exit TypeProf::LSP::Reader#read
require "typeprof"
require "stringio"
lsp = TypeProf::LSP
request = StringIO.new
out = StringIO.new
writer = lsp::Writer.new(request)
writer.write(id: 33,method: "shutdown",params: {})
request.rewind
srv = lsp::Server.new({},lsp::Reader.new(request),lsp::Writer.new(out))
messages = lsp::Message
messages.inherited(messages::Initialize)
messages.build_table
p [:resolve,messages.find("initialize"),messages.find("unknown")]
srv.run
srv.add_workspaces([])
path = "/demo folder/é.rb"
uri = srv.path_to_uri(path)
pos = TypeProf::CodePosition.new(1,0)
p [:file,uri,srv.uri_to_path(uri),srv.target_path?(path)]
srv.each_core(path) { |core| p [:instance,core.class] }
p [:services,srv.aggregate_each_core(path) { |core| [core.class] }]
srv.update_file(path,"abc")
p [:lookups,srv.definitions(path,pos),srv.type_definitions(path,pos),srv.references(path,pos),srv.hover(path,pos),srv.rename(path,pos)]
srv.code_lens(path) { |range,title| p [:lens,range,title] }
srv.completion(path,".",pos) { |mid,sig| p [:completion,mid,sig] }
srv.signature_enabled = true
srv.publish_updated_diagnostics
srv.send_request("workspace/codeLens/refresh")
srv.send_notification("demo",state: "ok")
srv.send_response(id: 7,result: true)
srv.cancel_request(7)
msg = messages.new(srv,{id: 5,method: "noop",params: {}})
msg.run
msg.log("demo")
msg.notify("notify",success: true)
msg.respond("ok")
err = messages.new(srv,{id: 6})
err.respond_error(code: -32602,message: "invalid")
doc = {uri: uri,version: 1,text: "x"}
params = {workspaceFolders: [], id: 90, textDocument: doc, contentChanges: [], position: {line: 0, character: 0}, newName: "y", command: "typeprof.disableSignature"}
events = ["initialize","initialized","$/cancelRequest","textDocument/didOpen","textDocument/didChange","textDocument/definition","textDocument/typeDefinition","textDocument/references","textDocument/hover","textDocument/codeLens","textDocument/completion","textDocument/rename","textDocument/didClose","workspace/executeCommand","shutdown","exit"]
events.each_with_index do |method,id|
  handler = messages.find(method)
  handler.new(srv,{id: id+100,method: method,params: params}).run
  p [:dispatch,handler,srv.open_texts.size,srv.signature_enabled]
end
srv.exit
out.rewind
lsp::Reader.new(out).read do |response|
  p [:packet,response[:id],response[:method],response[:result].class,response[:error]&.fetch(:code)]
end
begin
  lsp::Reader.new(StringIO.new("bad\n\n")).read { |packet| p [:unexpected,packet] }
rescue lsp::Reader::ProtocolError => e
  p [:invalid,e.class]
end

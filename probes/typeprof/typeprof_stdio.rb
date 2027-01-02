# targets: TypeProf::LSP::Server.start_stdio TypeProf::CLI::CLI#run_lsp TypeProf::CLI::CLI#run
require "typeprof"
require "stringio"
lsp = TypeProf::LSP
wire = StringIO.new
writer = lsp::Writer.new(wire)
writer.write(id: 1,method: "shutdown",params: {})
writer.write(method: "exit",params: {})
cli = TypeProf::CLI::CLI.new(["--no-collection","--lsp","--stdio"])
[:stdio,:lsp,:cli].each do |entry|
  input = StringIO.new(wire.string)
  output = StringIO.new
  prev_in,prev_out = $stdin,$stdout
  begin
    $stdin,$stdout=input,output
    case entry
    when :stdio then lsp::Server.start_stdio({})
    when :lsp then cli.run_lsp
    when :cli then cli.run
    end
  ensure
    $stdin,$stdout=prev_in,prev_out
  end
  output.rewind
  lsp::Reader.new(output).read { |packet| p [:reply,entry,packet] }
end

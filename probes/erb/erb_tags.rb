# targets: ERB::Compiler#compile_stag ERB::Compiler#compile_etag ERB::Compiler#compile_content ERB::Compiler::Scanner#etags ERB::Compiler::Scanner#scan ERB::Compiler::Scanner#stag ERB::Compiler::Scanner#stag= ERB::Compiler::Scanner#stags
require "erb"
c = ERB::Compiler.new(nil)
c.compile("")
scan = ERB::Compiler::Scanner.new("", nil, false)
p [:defaults, scan.stags, scan.etags, scan.stag, scan.scan]
out = ERB::Compiler::Buffer.new(c)
c.compile_stag("<%=", out, scan)
p [:open, scan.stag]
c.compile_etag("7", out, scan)
c.compile_etag("%>", out, scan)
p [:closed, scan.stag]
scan.stag = "<%#"
c.compile_content(scan.stag, out)
out.close
p [:source, out.script]

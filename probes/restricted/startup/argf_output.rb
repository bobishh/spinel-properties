# targets: ARGF.inplace_mode ARGF.inplace_mode= ARGF.to_write_io ARGF.write ARGF.print ARGF.printf ARGF.putc ARGF.puts
File.write("source", "old\n")
ARGV.replace(["source"])
p [:before, ARGF.inplace_mode]
ARGF.inplace_mode = ".saved"
first = ARGF.gets
output = ARGF.to_write_io
count = ARGF.write("new")
ARGF.print("-")
ARGF.printf("%02d", 7)
ARGF.putc(33)
ARGF.puts("ok")
output.flush
ARGF.close
ARGF.inplace_mode = nil
STDOUT.puts [:result, first, count, File.read("source.saved"), File.read("source")].inspect

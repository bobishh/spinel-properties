# targets: IO#pathconf
require "etc"
IO.pipe do |reader,writer|
  left=reader.pathconf(Etc::PC_PIPE_BUF)
  right=writer.pathconf(Etc::PC_PIPE_BUF)
  p [:minimum,left>=512,left==right]
  writer.close
  begin
    writer.pathconf(Etc::PC_PIPE_BUF)
  rescue IOError => e
    p [:closed,e.class]
  end
end

# targets: IO#fcntl
require "fcntl"
IO.pipe do |reader,writer|
  p [reader.fcntl(Fcntl::F_GETFD)&Fcntl::FD_CLOEXEC, writer.fcntl(Fcntl::F_GETFD)&Fcntl::FD_CLOEXEC]
  reader.close
  begin
    reader.fcntl(Fcntl::F_GETFD)
  rescue IOError => error
    p [:closed,error.class]
  end
end

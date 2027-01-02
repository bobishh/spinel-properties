# targets: IO.pipe IO.select IO#wait IO#wait_readable IO#wait_writable IO#wait_priority IO#read_nonblock IO#write_nonblock IO#close_read IO#close_write
IO.pipe do |r, w|
  p [:empty, IO.select([r], nil, nil, 0).nil?, r.wait_readable(0), r.wait_priority(0), r.read_nonblock(1, exception: false)]
  p [:write, w.wait_writable(0).equal?(w), w.write_nonblock("abc")]
  p [:ready, r.wait(0).equal?(r), IO.select([r], nil, nil, 0)[0] == [r]]
  p [:take, r.read_nonblock(5, exception: false), r.read_nonblock(1, exception: false)]
  p [:finish, w.close_write, w.closed?, r.read_nonblock(1, exception: false)]
  p [:close, r.close_read, r.closed?]
end

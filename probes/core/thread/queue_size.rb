# targets: Thread::SizedQueue#<< Thread::SizedQueue#clear Thread::SizedQueue#close Thread::SizedQueue#deq Thread::SizedQueue#enq Thread::SizedQueue#max Thread::SizedQueue#max= Thread::SizedQueue#num_waiting Thread::SizedQueue#pop Thread::SizedQueue#push Thread::SizedQueue#shift
q = Thread::SizedQueue.new(2)
p [:size, q.max, q.num_waiting, (q << :first).equal?(q), q.push(:second, true).equal?(q)]
begin
  q.push(3, true)
rescue ThreadError => e
  p [:full, e.class, q.size]
end
q.max = 3
p [:expanded, q.max, q.enq(:third, true).equal?(q), q.deq(true), q.shift(true), q.pop(true)]
begin
  q.pop(true)
rescue ThreadError => e
  p [:empty, e.class]
end
q << 1
p [:clear, q.clear.equal?(q), q.size, q.close.equal?(q), q.closed?]
begin
  q.enq(2, true)
rescue ClosedQueueError => e
  p [:closed, e.class]
end

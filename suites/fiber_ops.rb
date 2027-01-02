
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  case f[0]
  when "fib_pause"
    q=Fiber.new { |x| y=Fiber.yield(x+1)
    y*2 }
    [q.alive?,q.resume(a),q.alive?,q.resume(b),q.alive?]
  when "fib_many"
    q=Fiber.new { Fiber.yield(a,b) }
    [q.resume,q.resume(b,a)]
  when "fib_over"
    q=Fiber.new { a }
    q.resume
    q.resume(b)
  when "fib_failure"
    q=Fiber.new { begin
    Fiber.yield(a)
    rescue ArgumentError
    b
    end }
    [q.resume,q.raise(ArgumentError),q.alive?]
  when "fib_current"
    outer=Fiber.current
    q=Fiber.new { [Fiber.current.equal?(outer),Fiber.current.blocking?,a] }
    [q.resume,Fiber.current.equal?(outer)]
  end

end

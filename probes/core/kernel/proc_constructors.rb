# targets: Kernel.lambda Kernel.proc Proc.new
strict = Kernel.lambda { |x, y| [x, y] }
loose = Kernel.proc { |x, y| [x, y] }
plain = Proc.new { |x, y| [x, y] }
[strict, loose, plain].each do |f|
  p [:shape, f.lambda?, f.arity, f.call(1, 2)]
  [[1], [[1, 2]], [1, 2, 3]].each do |args|
    begin
      p [:call, f.call(*args)]
    rescue ArgumentError => e
      p [:error, e.class]
    end
  end
end
begin
  Proc.new
rescue ArgumentError => e
  p [:no_block, e.class]
end

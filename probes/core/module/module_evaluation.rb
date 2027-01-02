# targets: Module#class_eval Module#module_eval Module#module_exec Module#class_exec
def sample_eval(n)
  m = Module.new
  p [:block, m.module_eval { |arg| [self == m, arg == self, n] }]
  p [:exec, m.module_exec(n, 2) { |x, y| x + y }, m.class_exec(n) { |x| self == m && x }]
  p [:source, m.module_eval("Token = 7", "probe.rb", 20), m.class_eval("[Token, __LINE__]", "probe.rb", 30)]
  begin
    m.class_eval { raise "inside" }
  rescue RuntimeError => e
    p [:reset, e.message, self == m]
  end
end
sample_eval(5)

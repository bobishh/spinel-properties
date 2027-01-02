# targets: Binding#eval SyntaxError#path
def evaluate_binding(x)
  b = binding
  p [:capture, b.eval("x * 2"), b.eval("x += 1"), x]
  begin
    b.eval("1 +", "probe.rb", 21)
  rescue SyntaxError => e
    p [:bad, e.class, e.path, x]
  end
end
evaluate_binding(3)

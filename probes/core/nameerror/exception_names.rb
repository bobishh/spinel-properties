# targets: NameError#local_variables
def find_local(input)
  step = input + 1
  missing_variable_for_fixture
rescue NameError => e
  p [:locals, e.name, [:input, :step, :undefined] & e.local_variables, step]
end
find_local(2)
p [:created, NameError.new.local_variables]

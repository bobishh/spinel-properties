# targets: Binding#irb
# A closed input lets the console return without accepting commands.
STDIN.reopen(File::NULL, "r")
before = :unchanged
context = binding
context.irb(show_code: false)
p [:returned, context.local_variable_get(:before)]

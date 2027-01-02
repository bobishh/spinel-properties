# targets: Kernel.__callee__ Kernel.__method__ Kernel.__dir__ Kernel.global_variables Kernel.local_variables Kernel.eval
def source_probe(input)
  data = input + 2
  p [:context, Kernel.__method__, Kernel.__callee__, Kernel.__dir__ == File.dirname(File.expand_path(__FILE__))]
  p [:scope, [:input, :data, :absent] & Kernel.local_variables, Kernel.global_variables.include?(:$stdout)]
  p [:source, Kernel.eval("data * 2", binding, "probe.rb", 8)]
end
alias probe_alias source_probe
source_probe(2)
probe_alias(5)

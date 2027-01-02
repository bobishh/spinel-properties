# targets: Symbol.all_symbols
prior = Symbol.all_symbols
dynamic = ["spinel", "registry", "example"].join("_").to_sym
current = Symbol.all_symbols
p [:registry, prior.include?(dynamic), current.include?(dynamic), current.include?(:registry)]
current.clear
p [:snapshot, current.empty?, Symbol.all_symbols.include?(dynamic)]

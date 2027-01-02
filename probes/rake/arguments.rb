# targets: Rake::TaskArguments#[] Rake::TaskArguments#deconstruct_keys Rake::TaskArguments#each Rake::TaskArguments#extras Rake::TaskArguments#fetch Rake::TaskArguments#has_key? Rake::TaskArguments#inspect Rake::TaskArguments#key? Rake::TaskArguments#method_missing Rake::TaskArguments#names Rake::TaskArguments#new_scope Rake::TaskArguments#to_a Rake::TaskArguments#to_hash Rake::TaskArguments#to_s Rake::TaskArguments#values_at Rake::TaskArguments#with_defaults
require "rake"
a=Rake::TaskArguments.new([:name,:other],["x","y","z"])
p [a.names,a[:name],a.fetch(:missing,nil),a.key?(:other),a.has_key?(:missing),a.values_at(:name,:other)]
p [a.to_a,a.to_hash,a.to_s,a.inspect,a.extras,a.name,a.deconstruct_keys([:name])]
a.each { |k,v| p [k,v] }
p [a.new_scope([:name]).to_a,a.with_defaults(first:1).to_hash]

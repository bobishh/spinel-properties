# targets: RbConfig.expand RbConfig.fire_update! RbConfig.ruby
require "rbconfig"
base={"name"=>"x","path"=>"$(name)/v","nested"=>"$(path)"}
copy=base.transform_values(&:dup)
p [RbConfig.ruby.is_a?(String),RbConfig.expand(+"$(nested)",copy)]
p [RbConfig.fire_update!("name","y",base,copy),copy["nested"]]

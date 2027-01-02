# targets: main.inspect main.to_s $LOAD_PATH.resolve_feature_path
p [self.inspect, self.to_s]
kind, path = $LOAD_PATH.resolve_feature_path("fileutils")
p [kind, File.basename(path)]
p $LOAD_PATH.resolve_feature_path("absent/order-audit-feature")

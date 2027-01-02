# targets: DidYouMean::RequirePathChecker#corrections DidYouMean::RequirePathChecker#path DidYouMean::RequirePathChecker.requireables
require "did_you_mean"
class LocalPaths < DidYouMean::RequirePathChecker
  @requireables = ["fruit/apple", "fruit/pear"]
end
Missing = Struct.new(:path)
p [:dictionary, LocalPaths.requireables]
["fruit/aple", "missing"].each do |path|
  checker = LocalPaths.new(Missing.new(path))
  p [:path, checker.path, checker.corrections]
end

# targets: Kernel.select Kernel.test
p [:empty, Kernel.select([], [], [], 0)]
p [:missing, Kernel.test(?e, "absent.fixture")]
File.write("owned.fixture", "ok")
p [:file, Kernel.test(?f, "owned.fixture"), Kernel.test(?s, "owned.fixture")]
File.open("owned.fixture") do |io|
  result = Kernel.select([io], nil, nil, 0)
  p [:ready, result && result[0].include?(io)]
end

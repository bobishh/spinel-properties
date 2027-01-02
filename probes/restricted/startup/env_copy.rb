# targets: ENV.clone ENV.dup ENV.freeze
ENV.clear
ENV["COPY"] = "kept"
begin
  ENV.clone
rescue TypeError => e
  p [:clone, e.class]
end
begin
  ENV.dup
rescue TypeError => e
  p [:dup, e.class]
end
begin
  ENV.freeze
rescue TypeError => e
  p [:freeze, e.class]
end
p [:after, ENV["COPY"], ENV.frozen?]

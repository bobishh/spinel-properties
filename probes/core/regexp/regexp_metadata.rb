# targets: Regexp#inspect Regexp#named_captures Regexp#names Regexp#to_s Regexp.compile Regexp.linear_time?
[/ab/i, /(?<a>x)(?<b>y)?(?<a>z)/, /a\/b/m, /(a)\1/].each do |re|
  p [:metadata, re.inspect, re.to_s, re.names, re.named_captures]
  p [:compile, Regexp.compile(re.source, re.options) == re, Regexp.linear_time?(re)]
end
["ab", "["].each do |source|
  begin
    p [:syntax, source, Regexp.compile(source).match?("ab")]
  rescue RegexpError => e
    p [:syntax, source, e.class]
  end
end

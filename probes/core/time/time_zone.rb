# targets: Time#getgm Time#gmt_offset Time#isdst Time#utc Time#utc? Time#deconstruct_keys
["+00:00", "+05:45", "-08:00"].each do |zone|
  t = Time.new(2024, 1, 1, 1, 0, 0, zone)
  other = t.getgm
  p [:offset, t.gmt_offset, t.utc?, t.isdst, other.utc?, other.strftime("%F %T")]
  p [:fields, t.deconstruct_keys([:day, :hour, :min, :sec]), t.deconstruct_keys([:unknown])]
  p [:mutate, t.utc.equal?(t), t.utc?, t.gmt_offset, t == other]
end

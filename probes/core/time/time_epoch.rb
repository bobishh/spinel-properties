# targets: Time#eql? Time#hash Time#to_f Time#tv_nsec Time#tv_sec Time#tv_usec
[-1, 0, 42].each do |second|
  t = Time.at(second, 123456789, :nanosecond).getutc
  copy = t.getlocal("+05:30")
  p [:epoch, t.tv_sec, t.tv_usec, t.tv_nsec, t.to_f]
  p [:identity, t.eql?(copy), t.hash == copy.hash, t.eql?(t + 1), t.eql?(t.to_f)]
end

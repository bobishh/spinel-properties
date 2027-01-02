# targets: Ractor.make_shareable Ractor.shareable? Ractor.shareable_lambda Ractor.shareable_proc
xs = [1, [2]]
p [:before, Ractor.shareable?(xs)]
copy = Ractor.make_shareable(xs, copy: true)
p [:copy, xs == copy, xs.equal?(copy), xs.frozen?, copy.frozen?, copy.last.frozen?, Ractor.shareable?(copy)]
strict = Ractor.shareable_lambda { |x| x + 1 }
loose = Ractor.shareable_proc { |x| x + 1 }
p [:functions, strict.call(1), loose.call(2, 3), strict.lambda?, loose.lambda?, Ractor.shareable?(strict)]

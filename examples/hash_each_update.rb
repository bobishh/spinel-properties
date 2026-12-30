h = {a: 1, b: 2}
e = h.each
e.next
h[:b] = 3
p e.next

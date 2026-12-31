# Keep this file free of other iterator calls that could enable walk helpers.
def trace(family, op, a, b, k)
  h = {0 => a, 1 => b}
  slices = []
  if op == "map"
    h.map.each_slice(1) { |s| slices << s; h[1] = a + 1 }
  else
    h.collect.each_slice(1) { |s| slices << s; h[1] = a + 1 }
  end
  slices
end

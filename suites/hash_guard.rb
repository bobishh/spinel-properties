class GuardedHash < Hash
  def is_a?(klass)
    raise "dispatched is_a?"
  end
end

def run_request(fields)
  h = GuardedHash.new
  h[:k] = fields[1].to_i
  key = fields[2].to_i
  out = h.transform_keys({k: key})
  [out.keys.first, out[key]]
end

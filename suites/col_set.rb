def run_request(f)
  items = Set.new(f[1].split(",").map(&:to_i))
  key = f[2].to_i
  case f[0]
  when "col_set_add"
    added = items.add?(key)
    [added.equal?(items), items.add?(key).nil?, items]
  when "col_set_del"
    removed = items.delete?(key)
    [removed.equal?(items), items.delete?(key).nil?, items]
  when "col_set_map"
    mapped = items.map! { |v| v % key }
    [mapped.equal?(items), items]
  when "col_set_select"
    chosen = items.select! { |v| v % key == 0 }
    [chosen.nil?, chosen.equal?(items), items]
  else
    peer = f[2].split(",").map(&:to_i)
    case f[0]
    when "col_set_merge" then [items.merge(peer).equal?(items), items]
    when "col_set_sub"
      original = items
      [items.subtract(peer).equal?(items), original]
    when "col_set_cmp" then items <=> Set.new(peer)
    when "col_set_flat"
      items.add(Set.new(peer))
      [items.flatten!.equal?(items), items.flatten!.nil?, items]
    end
  end
end

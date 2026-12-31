def trace(family, op, a, b, k)
  case family
  when "pending_feed"
    h = op == "peek" ? {0 => a} : {}
    e = case op
        when "keys" then h.each_key
        when "values" then h.each_value
        else h.each
        end
    e.feed(a)
    first = if op == "peek"
              [e.peek, e.next]
            else
              begin
                e.next
              rescue StopIteration
                :stop
              end
            end
    second = begin
      e.feed(b)
    rescue TypeError
      :pending
    end
    [first, second]
  when "nested_stop"
    items = {0 => a, 1 => b}
    walk = case op
           when "chain" then items.each.chain([])
           when "product" then Enumerator.product(items.each)
           else items.each.to_enum
           end
    seen = if op == "raise"
             begin
               walk.each { raise "early" }
             rescue RuntimeError
               :raised
             end
           else
             walk.take(k % 2 + 1)
           end
    begin
      items[2] = k
      [seen, items.size]
    rescue RuntimeError
      [seen, :locked]
    end
  when "deferred_size"
    values = [a, b]
    cursor = begin
      values.each_with_index(k)
    rescue NotImplementedError
      return [:unsupported, :each_with_index]
    end

    before = cursor.size
    values << k if op == "append"
    values.pop if op == "delete"
    after = cursor.size
    pulled = begin
      cursor.next
    rescue StandardError => e
      e.class.name.to_sym
    end
    [before, after, pulled]
  end
end

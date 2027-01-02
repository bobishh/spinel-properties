def trace(family, op, a, b, k)
  items = [a, b].take(k)
  product = case op
            when "finite" then Enumerator.product((a..b), items)
            when "infinite" then Enumerator.product((a..), items)
            when "reverse" then Enumerator.product(items, (a..))
            when "unknown" then Enumerator.product(Enumerator.new { |y| y << a }, items)
            when "empty" then Enumerator.product((a..), [])
            end
  [product.size]
end

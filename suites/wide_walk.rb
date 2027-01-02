# Invalid comparisons are lazy. Observe the coerced receiver and argument too.
def run_request(f)
  start = f[3].to_i
  limit = Complex(f[4].to_i, f[5].to_i)
  enum = begin
    f[1] == "upto" ? start.upto(limit) : start.downto(limit)
  rescue StandardError => error
    return [:construct, error.class.name.to_sym]
  end
  begin
    case f[2]
    when "first" then enum.first
    when "next" then enum.next
    when "size" then enum.size
    end
  rescue NoMethodError => error
    [:read, error.name, error.receiver, error.args]
  rescue StandardError => error
    [:read, error.class.name.to_sym]
  end
end

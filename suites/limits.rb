# An error while constructing the Enumerator differs from one on consumption.
def lazy_limit(op, kind, read, start, bound, imag)
  limit = case kind
          when "complex" then Complex(bound, imag)
          when "string" then bound.to_s
          else bound
          end
  enum = op == "upto" ? start.upto(limit) : start.downto(limit)
  result = begin
    case read
    when "first" then enum.first
    when "next" then enum.next
    when "size" then enum.size
    end
  rescue StandardError => error
    error.class.name.to_sym
  end
  [:created, result]
end

def stored_bound(op, bound, input)
  range = op == "inclusive" ? (0.5..bound) : (0.5...bound)
  maximum = begin
    range.max
  rescue StandardError => error
    error.class.name.to_sym
  end
  clamped = begin
    input.clamp(range)
  rescue StandardError => error
    error.class.name.to_sym
  end
  [range.end, range.last, range.cover?(input), maximum, clamped]
end

class MembershipArgument
  attr_reader :calls
  def initialize(text)
    @text = text
    @calls = 0
  end

  def to_str
    @calls += 1
    @text
  end
end

def range_convert(op, a, b, item)
  range = a.chr..b.chr
  probe = MembershipArgument.new(item.chr)
  hit = op == "include" ? range.include?(probe) : range.member?(probe)
  [hit, probe.calls]
end

def run_request(f)
  case f[0]
  when "lazy_limit" then lazy_limit(f[1], f[2], f[3], f[4].to_i, f[5].to_i, f[6].to_i)
  when "stored_bound" then stored_bound(f[1], f[2].to_i, f[3].to_i)
  when "range_convert" then range_convert(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
  end
end

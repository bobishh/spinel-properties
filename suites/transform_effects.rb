class FetchMap < Hash
  def fetch(*args)
    raise "unexpected fetch"
  end
end

class KeyConversion
  def initialize(log, mode, key, other)
    @log = log
    @mode = mode
    @key = key
    @other = other
  end

  def to_hash
    @log << :to_hash
    raise TypeError if @mode == "bad"
    {@key => @other}
  end
end

class FallbackBlock
  def initialize(log)
    @log = log
  end

  def to_proc
    @log << :to_proc
    proc { |k| @log << k; k + 1 }
  end
end

# The receiver and the returned Hash can differ after a non-bang call.
def run_request(fields)
  family, mode, shape = fields[0], fields[1], fields[2]
  key, other = fields[3].to_i, fields[4].to_i
  log = []
  h = case shape
      when "empty" then {}
      when "one" then {key => other}
      when "two" then {key => other, key + 1 => key}
      end
  begin
    result = case family
             when "safe_bang_keys"
               h&.transform_keys!((log << :argument; raise ArgumentError if mode == "raise"; {key => other}))
             when "mapping_fetch"
               mapping = FetchMap.new
               mapping[key] = other
               if mode == "keys"
                 h.transform_keys(mapping)
               else
                 h.transform_keys!(mapping)
               end
             when "mapping_steps"
               h.transform_keys(KeyConversion.new(log, mode, key, other), &FallbackBlock.new(log))
             when "transform_keywords"
               if mode == "values"
                 h.transform_values(x: (log << :argument; key)) { |v| log << v; v + other }
               else
                 h.transform_values!(x: (log << :argument; key)) { |v| log << v; v + other }
               end
             end
    [result, log, h]
  rescue NoMethodError => e
    args = family == "transform_keywords" ? e.args : e.args.length
    [e.name, args, log, h]
  rescue StandardError => e
    [e.class.name.to_sym, log, h]
  end
end

def run_request(fields)
  trace(fields[0], fields[1], fields[2].to_i, fields[3].to_i, fields[4].to_i)
end

# Probes return explicitly ordered arrays of scalar observations.
def result_value(value) = value

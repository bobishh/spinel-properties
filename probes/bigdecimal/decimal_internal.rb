# targets: BigDecimal::Internal.coerce_to_bigdecimal BigDecimal::Internal.coerce_validate_prec BigDecimal::Internal.infinity_computation_result BigDecimal::Internal.nan_computation_result
require "bigdecimal"
p [:special, BigDecimal::Internal.infinity_computation_result.infinite?, BigDecimal::Internal.nan_computation_result.nan?]
p [:coerce, BigDecimal::Internal.coerce_to_bigdecimal(Rational(1, 8), 2, :power)]
[3, 0, -1].each do |n|
  begin
    p [:precision, n, BigDecimal::Internal.coerce_validate_prec(n, :sqrt)]
  rescue ArgumentError => e
    p [:precision, n, e.class]
  end
end

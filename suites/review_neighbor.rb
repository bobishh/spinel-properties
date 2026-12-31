# A separate walk can cause the compiler to load stepwise iterator helpers.
{0 => 1}.each.with_index { |pair, i| pair }

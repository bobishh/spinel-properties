p "".b.gsub(//) { "é" }.encoding.name
p "".b.gsub(//).with_index { "é" }.encoding.name

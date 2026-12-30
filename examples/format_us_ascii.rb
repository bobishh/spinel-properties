text = (+"%s").force_encoding("US-ASCII")
p sprintf(text, "a").encoding.name
p (text % "a").encoding.name

char = (+"%c").force_encoding("US-ASCII")
p sprintf(char, 128).bytes
p (char % 128).bytes

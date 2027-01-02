# targets: Matrix#abs Matrix#adjoint Matrix#conj Matrix#conjugate Matrix#imag Matrix#imaginary Matrix#real Matrix#real? Matrix#rect Matrix#rectangular Matrix#round Matrix#elements_to_f Matrix#elements_to_i Matrix#elements_to_r
require "matrix"
m = Matrix[[Complex(3, 4), Complex(0, -1)]]
p [:complex, m.real?, m.real, m.imag, m.imaginary, m.rect, m.rectangular]
p [:mirrors, m.adjoint, m.conj, m.conjugate, m.abs]
n = Matrix[[0.5, -1.75]]
p [:cast, n.round(1), n.elements_to_f, n.elements_to_i, n.elements_to_r]

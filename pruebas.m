function pruebas(vars)
for z = 0:vars
	[n, p, s] = DECODI(z)
	assert (CODI (n, p, s), z);
endfor
endfunction

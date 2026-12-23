function test_bijeccion (N)
% test_bijeccion (N)
%   Comprueba que DECODI y CODI son inversas una de otra.
  if (nargin == 0)
    N = 100;
  endif
  rand ("state", 1);

  % 1) z -> programa -> z : ningun numero se pierde ni se repite
  for z = 0:N-1
    [n, p, s] = DECODI (z);
    assert (CODI (n, p, s), sprintf ("%d", z));
  endfor
  printf ("OK  z -> programa -> z   para z = 0..%d\n", N-1);

  % 1b) recorre los codigos: aqui salen los while y las secuencias
  for c = 0:300
    z = char (cantorK ({0, 0, c}));
    [n, p, s] = DECODI (z);
    assert (CODI (n, p, s), z);
  endfor
  printf ("OK  z -> programa -> z   para los codigos 0..300\n");

  % 2) numeros grandes, muy por encima de 2^53
  for t = 1:30
    z = [char("1" + randi (9) - 1), char("0" + randi (10, 1, 19 + randi (5)) - 1)];
    [n, p, s] = DECODI (z);
    assert (CODI (n, p, s), z);
  endfor
  printf ("OK  z -> programa -> z   con 30 numeros de 21 a 25 cifras\n");

  % 3) programa -> z -> programa : cualquier programa tiene su numero
  for t = 1:200
    n = randi (4) - 1;
    s = programaAleatorio (2);
    k = max ([n, cellfun(@(c) str2double (c{1}), regexp (s, 'X(\d+)', "tokens"))]);
    p = k + randi (3) - 1;
    [n2, p2, s2] = DECODI (CODI (n, p, s));
    assert ({n2, p2, s2}, {n, p, s});
  endfor
  printf ("OK  programa -> z -> programa   con 200 programas aleatorios\n");
endfunction

function s = programaAleatorio (prof)
  partes = cell (1, randi (3));
  for i = 1:length (partes)
    v = randi (4, 1, 2);
    switch (randi (4 + (prof > 0)))
      case 1, partes{i} = sprintf ("X%d:=0", v(1));
      case 2, partes{i} = sprintf ("X%d:=X%d", v);
      case 3, partes{i} = sprintf ("X%d:=X%d+1", v);
      case 4, partes{i} = sprintf ("X%d:=X%d-1", v);
      case 5, partes{i} = sprintf ("while X%d!=0 do %s od", v(1), programaAleatorio (prof - 1));
    endswitch
  endfor
  s = strjoin (partes, "; ");
endfunction

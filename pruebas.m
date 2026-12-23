function pruebas (ultimo)
% pruebas (ultimo)
%   Recorre los CODIGOS 0..ultimo dejando fijas las entradas (n = 0), que es
%   donde se ve avanzar el lenguaje. z es el numero de cada programa.
  if (nargin == 0)
    ultimo = 20;
  endif
  for c = 0:ultimo
    z = char (cantorK ({0, 0, c}));
    [~, ~, s] = DECODI (z);
    printf ("codigo %3d  (z = %s):  %s\n", c, z, s);
  endfor
endfunction

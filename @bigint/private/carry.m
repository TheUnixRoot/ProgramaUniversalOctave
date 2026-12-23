function v = carry (v)
% Normaliza las cifras en base 10^6 (acarreos y prestamos) y quita ceros
% sobrantes. El valor total representado no puede ser negativo.
  B = 1e6;
  c = floor (v / B);
  while (any (c))
    v = [v - c * B, 0] + [0, c];
    c = floor (v / B);
  endwhile
  k = find (v, 1, "last");
  if (isempty (k))
    v = 0;
  else
    v = v(1:k);
  endif
endfunction

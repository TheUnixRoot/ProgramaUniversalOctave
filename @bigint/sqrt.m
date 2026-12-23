function r = sqrt (a)
% Raiz cuadrada ENTERA: el mayor r con r*r <= a  (metodo de Newton)
  d = a.d;
  if (length (d) <= 2)
    r = bigint (floor (sqrt (double (a))));
    return;
  endif
  % Aproximacion inicial por exceso a partir de las cifras altas
  s = max (0, floor ((length (d) - 4) / 2));
  alto = d(2*s+1:end) * (1e6 .^ (0:length (d) - 2*s - 1))';
  x0 = ceil (sqrt (alto) * (1 + 1e-12)) + 2;
  r = wrap ([zeros(1, s), bigint(x0).d]);
  while (true)
    y = (r + a / r) / 2;
    if (y >= r)
      break;
    endif
    r = y;
  endwhile
endfunction

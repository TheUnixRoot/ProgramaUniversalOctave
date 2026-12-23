function r = mtimes (a, b)
  x = bigint (a).d;
  y = bigint (b).d;
  if (length (x) > length (y))
    [x, y] = deal (y, x);
  endif
  % Por bloques, para que las sumas de conv no pasen nunca de 2^53
  bloque = 4000;
  d = zeros (1, length (x) + length (y));
  for i = 1:bloque:length (x)
    parte = conv (x(i:min (i + bloque - 1, end)), y);
    idx = i:(i + length (parte) - 1);
    d(idx) += parte;
    d = carry (d);
    d(end+1:length (x) + length (y)) = 0;
  endfor
  r = wrap (carry (d));
endfunction

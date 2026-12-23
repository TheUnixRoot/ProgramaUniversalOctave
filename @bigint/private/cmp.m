function s = cmp (x, y)
% -1, 0 o 1 segun x < y, x == y, x > y (vectores de cifras normalizados)
  s = sign (length (x) - length (y));
  if (s == 0)
    k = find (x != y, 1, "last");
    if (! isempty (k))
      s = sign (x(k) - y(k));
    endif
  endif
endfunction

function r = minus (a, b)
  x = bigint (a).d;
  y = bigint (b).d;
  if (cmp (x, y) < 0)
    error ("bigint: la resta saldria negativa");
  endif
  r = wrap (sub (x, y));
endfunction

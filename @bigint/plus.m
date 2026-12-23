function r = plus (a, b)
  x = bigint (a).d;
  y = bigint (b).d;
  n = max (length (x), length (y));
  x(end+1:n) = 0;
  y(end+1:n) = 0;
  r = wrap (carry (x + y));
endfunction

function r = mod (a, b)
  a = bigint (a);
  r = a - (a / b) * b;
endfunction

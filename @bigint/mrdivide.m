function r = mrdivide (a, b)
% Division ENTERA (redondea hacia abajo)
  r = wrap (quot (bigint (a).d, bigint (b).d));
endfunction

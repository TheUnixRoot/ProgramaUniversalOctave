function r = sub (x, y)
% x - y sobre vectores de cifras, con x >= y
  x(1:length (y)) -= y;
  r = carry (x);
endfunction

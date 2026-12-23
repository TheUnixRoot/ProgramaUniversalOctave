function [x, y] = decantor2(z)
% [x, y] = decantor2(z)
% 	Inversa de la funcion de Cantor para parejas: cantorK({x, y}) == z

  z = bigint (z);
  t = floor ((sqrt (8*z+1) - 1) / 2);    % mayor t con cantorK([t 0]) <= z
  y = z - t*(t+1)/2;
  x = t - y;
endfunction

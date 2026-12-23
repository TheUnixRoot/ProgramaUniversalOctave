function s = char (a)
% Representacion decimal
  s = sprintf ("%d", a.d(end));
  if (length (a.d) > 1)
    s = [s, sprintf("%06d", a.d(end-1:-1:1))];
  endif
endfunction

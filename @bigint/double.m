function x = double (a)
% Exacto solo hasta 2^53
  x = a.d * (1e6 .^ (0:length (a.d) - 1))';
endfunction

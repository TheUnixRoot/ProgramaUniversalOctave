function v = decantorKi(z, k, i)
% v = decantorKi(z, k, i)
% 	z : number to decode using the inverse of the Cantor coding function (natural number)
% 	k : size of the original vector (natural number)
% 	i : index of the component to get from coded vector (natural number)
% 	v : ith component of z decoded as a vector of k components (bigint)
% 
% Where 1 <= i <= k
% 
% Examples:
%	decantorKi(0, 3, 2)
% 	decantorKi(4, 1, 1)
%
%	Juan Pedro Domínguez Berdún
%

  v = bigint (z);
  while (k > 1 && i > 1)
    [~, v] = decantor2 (v);
    k--;
    i--;
  endwhile
  if (k > 1)
    v = decantor2 (v);
  endif
endfunction

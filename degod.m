function deg = degod(z, i)
% deg = degod(z, i)
% 	z : number to decode using the inverse of the Gödel coding function (natural number)
% 	i : index of the component to get from coded vector (natural number)
% 	deg : ith component of the coded vector as z (bigint)
% 
% Where 0 < i
% 
% Returns the ith component of a vector coded using Gödel function
% if the ith component is greater than vector's size, returns 0
% 
% Example:
% 	degod(0, 1)
%	degod(46, 2)
%
%	Juan Pedro Domínguez Berdún
%

  deg = bigint (0);
  z = bigint (z);
  if (z != 0)
    [lm1, resto] = decantor2 (z - 1);
    if (i <= lm1 + 1)
      deg = decantorKi (resto, double (lm1) + 1, i);
    endif
  endif

endfunction

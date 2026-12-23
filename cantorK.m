function r = cantorK(x)
% r = cantorK(x)
% 	x : vector to apply Cantor function (vector or cell of natural numbers)
% 	r : result value of the function (bigint)
% 
% Produce the Cantor codification of the vector of natural numbers for 
% not empty vectors
% 
% Examples:
% 	cantorK([1 2 5 6])
%	cantorK([1:10])
%	x = [1:5], cantorK(x)
%
%	Juan Pedro Domínguez Berdún
% 

  if (! iscell (x))
    x = num2cell (x);
  endif

  r = bigint (x{end});
  for i = length (x)-1:-1:1
    r = cantor2 (bigint (x{i}), r);
  endfor
endfunction

function s = cantor2(x,y)
% base case where the function is solved
  s = (x+y)*(x+y+1)/2+y;
endfunction

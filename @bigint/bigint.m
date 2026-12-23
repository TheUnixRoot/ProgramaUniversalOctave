function a = bigint (x)
% a = bigint (x)
%   Entero natural de precision arbitraria.
%   x : numero natural (double exacto), cadena de digitos u otro bigint
%
%   Se guarda en base 10^6, la cifra menos significativa primero.

  if (nargin == 0)
    x = 0;
  endif

  if (isa (x, "bigint"))
    a = x;
    return;
  endif

  if (ischar (x))
    x = strtrim (x);
    if (isempty (regexp (x, '^\d+$', "once")))
      error ("bigint: '%s' no es un numero natural", x);
    endif
    x = [repmat("0", 1, mod (-length (x), 6)) x];
    d = fliplr (str2double (cellstr (reshape (x, 6, [])'))');
  else
    if (! isscalar (x) || x < 0 || x != fix (x) || x > flintmax ())
      error ("bigint: se esperaba un natural exacto; los mayores de 2^53 pasalos como cadena");
    endif
    d = double (x);
  endif

  a = class (struct ("d", carry (d)), "bigint");
endfunction

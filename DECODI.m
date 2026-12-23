function [n, p, s] = DECODI(z)
% [n, p, s] = DECODI(z)
% 	z : natural que codifica un programa WHILE (numero, o cadena si es > 2^53)
% 	n : numero de variables de entrada
% 	p : numero total de variables
% 	s : codigo WHILE
%
% Sin argumentos de salida, imprime el programa.
% Es la inversa exacta de CODI.
%
% Example:
% 	DECODI(5)
% 
% Juan Pedro Domínguez Berdún
%

  [nb, resto] = decantor2 (z);
  [extra, codigo] = decantor2 (resto);
  [s, k] = decodeCode (codigo);
  if (nb > k)
    k = nb;
  endif

  n = toOutput (nb);
  p = toOutput (extra + k);

  if (nargout == 0)
    printf ("n = %s\np = %s\n%s\n", num2str (n), num2str (p), s);
    clear n p s;
  endif

endfunction


function v = toOutput (b)
% double si es exacto, cadena decimal si no
  if (b <= flintmax ())
    v = double (b);
  else
    v = char (b);
  endif
endfunction


function [s, k] = decodeCode (c)
% c = god([sentencias]) - 1.  k es el mayor indice de variable usado.
  MAXSENT = 10000;
  [lm1, resto] = decantor2 (c);
  if (lm1 >= MAXSENT)
    error ("DECODI: el programa tiene %s + 1 sentencias, demasiadas para escribirlo", char (lm1));
  endif
  len = double (lm1) + 1;

  partes = cell (1, len);
  k = bigint (1);
  for i = 1:len
    if (i < len)
      [sent, resto] = decantor2 (resto);
    else
      sent = resto;
    endif
    [partes{i}, kk] = decodeSent (sent);
    if (kk > k)
      k = kk;
    endif
  endfor
  s = strjoin (partes, "; ");
endfunction


function [s, k] = decodeSent (c)
% El resto de dividir entre 5 da el tipo de sentencia
  t = double (mod (c, 5));
  q = (c - t) / 5;

  if (t == 0)
    k = q + 1;
    s = ["X" char(k) ":=0"];
    return;
  endif

  [a, b] = decantor2 (q);
  i = a + 1;
  if (t == 4)
    [cuerpo, k] = decodeCode (b);
    s = ["while X" char(i) "!=0 do " cuerpo " od"];
  else
    k = b + 1;
    sufijo = {"", "+1", "-1"}{t};
    s = ["X" char(i) ":=X" char(k) sufijo];
  endif
  if (i > k)
    k = i;
  endif
endfunction

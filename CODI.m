function z = CODI (n, p, s)
% z = CODI (n, p, s)
%   n : numero de variables de entrada
%   p : numero total de variables, p >= max (n, mayor indice usado en s)
%   s : codigo WHILE, sentencias separadas por ';'
%         Xi:=0   Xi:=Xj   Xi:=Xj+1   Xi:=Xj-1   while Xi!=0 do ... od
%   z : natural que codifica el programa, como cadena decimal (es enorme)
%
%   Es la inversa exacta de DECODI.
%
% Example:
%   CODI (1, 2, "X2:=X1; while X2!=0 do X2:=X2-1 od")

  t = tokenize (s);
  [codigo, k, pos] = parseCode (t, 1);
  if (pos <= length (t))
    error ("CODI: sobra '%s' al final del programa", t{pos});
  endif

  n = bigint (n);
  p = bigint (p);
  if (n > k)
    k = n;
  endif
  if (p < k)
    error ("CODI: p tiene que ser al menos %s", char (k));
  endif

  z = char (cantorK ({n, p - k, codigo}));

endfunction


function t = tokenize (s)
  patron = 'while|do|od|X\d+|:=|!=|≠|\d+|[;+\-]';
  [t, resto] = regexp (s, patron, "match", "split");
  basura = strtrim (strjoin (resto, " "));
  if (! isempty (basura))
    error ("CODI: no entiendo '%s'", basura);
  endif
endfunction


function [codigo, k, pos] = parseCode (t, pos)
% codigo = god([sentencias]) - 1
  sents = {};
  k = bigint (1);
  do
    [sents{end+1}, kk, pos] = parseSent (t, pos);
    if (kk > k)
      k = kk;
    endif
    seguir = pos <= length (t) && strcmp (t{pos}, ";");
    if (seguir)
      pos++;
      seguir = pos <= length (t) && ! strcmp (t{pos}, "od");
    endif
  until (! seguir)
  codigo = god (sents) - 1;
endfunction


function [c, k, pos] = parseSent (t, pos)
  if (pos <= length (t) && strcmp (t{pos}, "while"))
    [i, pos] = variable (t, pos + 1);
    if (pos > length (t) || ! any (strcmp (t{pos}, {"!=", "≠"})))
      error ("CODI: falta '!=' en el while");
    endif
    pos = expect (t, pos + 1, "0");
    pos = expect (t, pos, "do");
    [cuerpo, k, pos] = parseCode (t, pos);
    pos = expect (t, pos, "od");
    c = 5 * cantorK ({i - 1, cuerpo}) + 4;
    if (i > k)
      k = i;
    endif
    return;
  endif

  [i, pos] = variable (t, pos);
  pos = expect (t, pos, ":=");
  if (pos <= length (t) && strcmp (t{pos}, "0"))
    c = 5 * (i - 1);
    k = i;
    pos++;
    return;
  endif

  [j, pos] = variable (t, pos);
  tipo = 1;
  if (pos <= length (t) && any (strcmp (t{pos}, {"+", "-"})))
    tipo = 2 + strcmp (t{pos}, "-");
    pos = expect (t, pos + 1, "1");
  endif
  c = 5 * cantorK ({i - 1, j - 1}) + tipo;
  if (i > j)
    k = i;
  else
    k = j;
  endif
endfunction


function [i, pos] = variable (t, pos)
  if (pos > length (t) || t{pos}(1) != "X")
    error ("CODI: se esperaba una variable");
  endif
  i = bigint (t{pos}(2:end));
  if (i == 0)
    error ("CODI: las variables empiezan en X1");
  endif
  pos++;
endfunction


function pos = expect (t, pos, palabra)
  if (pos > length (t) || ! strcmp (t{pos}, palabra))
    error ("CODI: se esperaba '%s'", palabra);
  endif
  pos++;
endfunction

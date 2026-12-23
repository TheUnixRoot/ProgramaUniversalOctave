function z = CODI (n, p, s)

r = max (n, max (varRegExp (s)));

if (p < r)
	error ("CODI: p tiene que ser al menos %d", r);
end

z = cantorK([n (p - r) Codi(s)]);

if (z >= flintmax ())
	error ("CODI: el numero del programa no cabe en 2^53");
end

endfunction

function z = Codi (s)
% Codigo de una secuencia: se corta por los ';' que no esten dentro de un while

[tok, ini] = regexp(s, "\\<do\\>|\\<od\\>|;", "match", "start");
prof = 0;
desde = 1;
dec = [];
for i = 1:length (tok)
	if strcmp (tok{i}, "do")
		prof++;
	elseif strcmp (tok{i}, "od")
		prof--;
	elseif (prof == 0)
		dec = [dec codi(s(desde:ini(i)-1))];
		desde = ini(i) + 1;
	end
end
if ~isempty (strtrim (s(desde:end)))
	dec = [dec codi(s(desde:end))];
end

z = god (dec) - 1;

endfunction

function z = codi (s)
% Numero de una sentencia

s = strtrim (s);
w = regexp(s, '^while\s+X(\d+)\s*!=\s*0\s+do\s+(.*)\s+od$', "tokens", "once");
a = regexp(s, '^X(\d+)\s*:=\s*0$', "tokens", "once");
b = regexp(s, '^X(\d+)\s*:=\s*X(\d+)$', "tokens", "once");
c = regexp(s, '^X(\d+)\s*:=\s*X(\d+)\s*([+-])\s*1$', "tokens", "once");

if ~isempty (w)
	z = 5 * cantorK ([str2double(w{1})-1 Codi(w{2})]) + 4;
elseif ~isempty (a)
	z = 5 * (str2double (a{1}) - 1);
elseif ~isempty (b)
	z = 5 * cantorK ([str2double(b{1})-1 str2double(b{2})-1]) + 1;
elseif ~isempty (c)
	z = 5 * cantorK ([str2double(c{1})-1 str2double(c{2})-1]) + 2 + strcmp (c{3}, "-");
else
	error ("CODI: sentencia no valida: '%s'", s);
end

endfunction

function n = varRegExp (s)
% Vector of numeric indexes of all variables in a WHILE-code as a string

  tok = regexp(s, 'X(\d+)', "tokens");
  n = unique (cellfun (@(t) str2double (t{1}), tok));

endfunction

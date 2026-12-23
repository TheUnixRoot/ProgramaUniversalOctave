function q = quot (a, b)
% Cociente entero de dos vectores de cifras (division larga)
  B = 1e6;
  n = length (b);

  if (n == 1)
    if (b == 0)
      error ("bigint: division por cero");
    endif
    q = zeros (size (a));
    r = 0;
    for i = length (a):-1:1
      t = r * B + a(i);
      q(i) = floor (t / b);
      r = t - q(i) * b;
    endfor
    q = carry (q);
    return;
  endif

  % Cada cifra del cociente se estima con las cifras altas y luego se corrige
  w = B .^ (0:3);
  bt = [0, b](n-1:n+1) * w(1:3)';
  q = zeros (size (a));
  r = 0;
  for i = length (a):-1:1
    r = carry ([a(i), r]);
    if (cmp (r, b) < 0)
      continue;
    endif
    ext = [0, r, 0];
    ext(end+1:n+2) = 0;
    qd = min (B - 1, floor ((ext(n-1:n+2) * w') / bt));
    t = carry (qd * b);
    while (cmp (t, r) > 0)
      t = sub (t, b);
      qd--;
    endwhile
    r = sub (r, t);
    while (cmp (r, b) >= 0)
      r = sub (r, b);
      qd++;
    endwhile
    q(i) = qd;
  endfor
  q = carry (q);
endfunction

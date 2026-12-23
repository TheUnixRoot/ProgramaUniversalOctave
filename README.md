# ProgramaUniversalOctave

La finalidad de este repositorio es publicar las diversas funciones necesarias para dado un número natural, obtener el programa WHILE asociado.
Una indexación de todos los posibles programas computables con sus variables de entrada y de salida, todo ello sintacticamente correcto.

Dicho repositorio comenzó como un trabajo de la facultad, pero debido a la complejidad para terminarlo, a pesar de estar próximo, lo dejo aquí subido.

## Uso

```octave
[n, p, s] = DECODI(7259)                  % while X1!=0 do X1:=0; od;
z = CODI(0, 1, "while X1!=0 do X1:=0 od") % 7259
pruebas(100)                              % muestra 0..100 y comprueba la vuelta
```

Los números son `double`: solo se admiten programas con `z < 2^53`.

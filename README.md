# ProgramaUniversalOctave

Biyección entre los números naturales y los programas WHILE, en GNU Octave.
Cada natural `z` es exactamente un programa `(n, p, código)` y viceversa.

Comenzó como un trabajo de la facultad.

## Uso

```octave
z = CODI (2, 3, "X3:=X1; while X2!=0 do X3:=X3+1; X2:=X2-1 od")  % suma
[n, p, s] = DECODI (z)    % devuelve el mismo programa
pruebas (30)              % primeros 30 códigos
test_bijeccion            % comprueba que CODI y DECODI son inversas
```

Los números grandes (mayores de 2^53) se pasan y se devuelven como cadenas.
No hace falta ningún paquete: la aritmética grande está en `@bigint`.

## La codificación

`z = <n, p - max(n,k), código>`, donde `<...>` es la función de emparejamiento
de Cantor y `k` el mayor índice de variable usado.

`código = Γ(s1, ..., sm) - 1`, donde `Γ` es la numeración de Gödel de listas.

| Sentencia            | Número                      |
|----------------------|-----------------------------|
| `Xi:=0`              | `5(i-1)`                    |
| `Xi:=Xj`             | `5<i-1, j-1> + 1`           |
| `Xi:=Xj+1`           | `5<i-1, j-1> + 2`           |
| `Xi:=Xj-1`           | `5<i-1, j-1> + 3`           |
| `while Xi!=0 do C od`| `5<i-1, código(C)> + 4`     |

No se salta ningún programa porque cada pieza (Cantor, `Γ`, el resto módulo 5)
es una biyección.

## Lo que es normal ver

- Los primeros números casi solo varían `n` y `p`: el código crece mucho más
  despacio que `z`. El primer `while` es `z = 7259`.
- Cada sentencia añadida duplica aproximadamente las cifras de `z`. Con 14
  sentencias ya son unas 29 000 cifras; programas mucho más largos no son
  manejables. Es propio de la codificación, no del código.

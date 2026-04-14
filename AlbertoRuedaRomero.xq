

for $libro in /biblioteca/libro[@categoria="programacion"]
where number($libro/precio) > 30
order by $libro/titulo descending
return
<resultado>
  titulo: {data ($libro/titulo)} - precio : {data ($libro/precio)}€
</resultado>



let $autor := distinct-values(/biblioteca/libro/autor)
for $a in $autor
let $total := count (/biblioteca/libro[autor = $a])
where $total > 1
return
  <resultado>{ $a } - Total: { $total } Libros</resultado>


for $libro in /biblioteca/libro
where number($libro/publicacion) > 2022
order by $libro/titulo descending
return
<ul>
  <li>{data ($libro/titulo)} (Novedad!!) {data ($libro/precio)}€</li>
</ul>

(: 1. Obtener todo el documento XML :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml') :)

(: 2. Obtener solo el texto de los nombres :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto/nombre/text() :)

(: 3. Filtrar el producto con id = 2 :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto[@id = 2] :)

(: 4. Obtener texto de nombre y precio de cada producto :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto/(nombre | precio)/text() :)

(: 5. Filtrar productos con stock menor a 10 :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto[xs:integer(stock) < 10] :)

(: 6. Sumar el stock total de todos los productos :)
(: sum(db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto/stock) :)

(: 7. Buscar productos que contengan "rat" en el nombre (sin importar mayúsculas) :)
(: db:get('tienda_ramiro_xml', 'catalogo/productos.xml')/productos/producto[contains(lower-case(nombre), 'rat')] :)

for $p in db:get("tienda_ramiro_xml", "catalogo/productos.xml")/productos/producto
where xs:integer($p/stock) < 10
order by xs:integer($p/stock)
return $p

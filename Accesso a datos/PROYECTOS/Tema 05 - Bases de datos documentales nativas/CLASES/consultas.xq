(: Ejecutar cada expresión por separado en BaseX. :)
(: Listado :)
db:get('tienda_ramiro_2_xml','catalogo/productos.xml')/productos/producto
(: Stock bajo: db:get('tienda_ramiro_2_xml','catalogo/productos.xml')/productos/producto[xs:integer(stock) < 10] :)
(: Documentos: db:list('tienda_ramiro_2_xml') :)
(: Añadir auxiliar: db:add('tienda_ramiro_2_xml', <proveedores/>, 'auxiliar/proveedores.xml') :)
(: Sustituir auxiliar: db:put('tienda_ramiro_2_xml', <proveedores><proveedor>Informática Norte</proveedor></proveedores>, 'auxiliar/proveedores.xml') :)
(: Eliminar auxiliar: db:delete('tienda_ramiro_2_xml','auxiliar/proveedores.xml') :)

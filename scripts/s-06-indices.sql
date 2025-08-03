--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 05-06-2024
--@Descripción: creacion de indices
create unique index contrato_renta_folio_iuk on contrato_renta(folio);
create unique index tarjeta_num_tarjeta_iuk on tarjeta(num_tarjeta);
create unique index vivienda_venta_folio_iuk on vivienda_venta(folio);
create unique index clabe_vivienda_idx on clabe_vivienda(clabe,vivienda_id);
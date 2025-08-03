<?php
/*
concatena la direccion de la ubicacion del header
de la pagina 

la variable inicio comprueba el header de la pagina principal 
*/
require  'app.php'

function incluirTemplate($nombre){
    include "includes/template/${nombre}.php" ; 
}
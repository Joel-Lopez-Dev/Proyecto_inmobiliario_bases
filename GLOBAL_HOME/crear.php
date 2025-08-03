<?php
  include '../GLOBAL_HOME/includes/templates/header.php' ; 
?>


<main class="contenedor seccion">
    <h1>CREAR Casa</h1>
    <a href="index_admin.php" class="boton boton-verde"> Volver</a>

    <form action="procesar.php" method="post" class="formulario">
        <fieldset>
            <legend>Informacion General</legend>

            <label for="ubicacion">UBICACION:</label>
            <input type="text" id="ubicacion" name="ubicacion" placeholder="Ubicacion Propiedad">

            <label for="capacidad">CAPACIDAD DE PERSONAS:</label>
            <input type="number" id="capacidad" name="capacidad" placeholder="Capacidad Propiedad">

            <label for="es_renta">ES PARA RENTA:</label>
            <input type="number" id="es_renta" name="es_renta" placeholder="Tipo Propiedad">

            <label for="es_vacaciones">ES PARA VACACIONES:</label>
            <input type="number" id="es_vacaciones" name="es_vacaciones" placeholder="Tipo Propiedad">

            <label for="es_venta">ES PARA VENTA:</label>
            <input type="number" id="es_venta" name="es_venta" placeholder="Tipo Propiedad">

            <label for="usuario">USUARIO:</label>
            <input type="number" id="usuario" name="usuario" placeholder="Dueño de Propiedad">

            <label for="status_id">STATUS ID DE VIVIENDA:</label>
            <input type="number" id="status_id" name="status_id" placeholder="Status de la Propiedad">
        </fieldset>

        <fieldset>
            <legend>Informacion de direccion</legend>

            <label for="desc_completa">DIRECCION COMPLETA:</label>
            <textarea id="desc_completa" name="desc_completa"></textarea>
        </fieldset>

        <input type="submit" value="Crear Propiedad" class="boton boton-verde">
    </form>
</main>

<?php
  include '../GLOBAL_HOME/includes/templates/footer.php' ; 
?>
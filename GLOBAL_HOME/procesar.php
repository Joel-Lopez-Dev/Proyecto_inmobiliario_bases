<?php
// Manejo de errores: mostrar todos los errores para propósitos de depuración
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

// Verificar si se ha enviado el formulario
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Intenta capturar cualquier error
    try {
        // Obtener los datos del formulario
        $ubicacion = $_POST['ubicacion'];
        $capacidad = $_POST['capacidad'];
        $es_renta = $_POST['es_renta'];
        $es_vacaciones = $_POST['es_vacaciones'];
        $es_venta = $_POST['es_venta'];
        $usuario = $_POST['usuario'];
        $status_id = $_POST['status_id'];
        $desc_completa = $_POST['desc_completa'];

        // Crear una matriz con los datos
        $datos = array(
            array($ubicacion, $capacidad, $es_renta, $es_vacaciones, $es_venta, $usuario, $status_id, $desc_completa)
        );

        // Nombre del archivo CSV y directorio donde se guardará
        $nombre_archivo = 'propiedades.csv';
        $directorio = '../GLOBAL_HOME/s_php/';

        // Abrir o crear el archivo CSV en modo escritura
        $archivo = fopen($directorio . $nombre_archivo, 'a');

        if ($archivo === false) {
            throw new Exception("Error al abrir el archivo CSV para escritura.");
        }

        // Escribir los datos en el archivo CSV
        foreach ($datos as $fila) {
            fputcsv($archivo, $fila);
        }

        // Cerrar el archivo
        fclose($archivo);

        // Redirigir de vuelta a la página principal
        header("Location: index_admin.php");
        exit();
    } catch (Exception $e) {
        // Mostrar cualquier error que ocurra durante el proceso
        echo "Error: " . $e->getMessage();
    }
} else {
    echo "El formulario no se ha enviado correctamente.";
}
?>

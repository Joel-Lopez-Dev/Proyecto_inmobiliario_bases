<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GLOBAL HOME</title>
    <link rel="stylesheet" href="../GLOBAL_HOME/build/css/app.css">
</head>
<body>
    
    <header class="header <?php echo isset($inicio) ? 'inicio' : '';?>">
        <div class="contenedor contenido-header">
            <div class="barra">
                <a href="../GLOBAL_HOME/index.php">
                    <img src="build/img/logo.svg" alt="Logotipo de GLOBAL HOME">
                </a>

                <div class="mobile-menu">
                    <img src="build/img/barras.svg" alt="icono menu responsive">
                </div>

                <div class="derecha">
                    <img class="dark-mode-boton" src="../GLOBAL_HOME/build/img/dark-mode.svg">
                    <nav class="navegacion">
                        <a href="nosotros.php">Nosotros</a>
                    </nav>
                </div>
                
            </div> <!--.barra-->
        </div>
    </header>
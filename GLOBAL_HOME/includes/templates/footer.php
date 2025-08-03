<footer class="footer seccion">
        <div class="contenedor contenedor-footer">
            <nav class="navegacion">
                <a href="nosotros.php">Nosotros</a>
            </nav>
        </div>

        <?php
            $fecha = date('y');
            echo $fecha;
        ?>
        <p class="copyright">Todos los derechos Reservados <?php $fecha = date('Y'); echo $fecha; ?> &copy;</p>
    </footer>

    <script src="build/js/bundle.min.js"></script>
</body>
</html>
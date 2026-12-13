# Karetas: demostración local en el PC de la sala

## Preparación

1. Copia karetas-demo-local.html a un pendrive.
2. En el PC de la sala, abre el archivo con doble clic en Chrome, Edge o Firefox. No requiere instalar Python, Oracle, MongoDB ni conexión a Internet.
3. Si ya hiciste una práctica en ese mismo navegador, pulsa **Restablecer demostración** al final de la página.

## Recorrido sugerido

1. **Eventos:** muestra los diez conciertos, sus recintos, aforos, entradas e ingresos. Señala el caso del evento 600: 2.100 entradas para 2.000 lugares.
2. **Cierres comerciales:** selecciona el evento 600 y pulsa **Simular cierre individual**. Abre su desglose: 600 VIP y 1.500 General, con ingresos por 75.000.000 pesos. Explica que el cierre queda OBSERVADO por superar el aforo.
3. Pulsa **Simular cierres pendientes**. Se cargan los nueve eventos terminados; el 1000 futuro queda fuera. Puedes seleccionar el 1000 individualmente para mostrar el rechazo simulado ORA-20011.
4. **Seguimiento:** crea una ficha para el evento 600. Asigna un responsable, cambia el estado a En revisión y agrega una observación.
5. Muestra los dos estados separados: **Oracle: OBSERVADO** y **MongoDB: EN_REVISION**. El panel confirma que los cambios administrativos no modifican el cierre comercial de la demostración.
6. Elimina la ficha de seguimiento. El cierre comercial del evento 600 sigue visible en la sección de cierres.

## Qué decir con claridad

Este panel es una **copia local simulada** para exponer con rapidez y sin depender de la red. Los datos iniciales provienen del caso sintético definido en scripts/00_base_proyecto.sql. Las acciones se guardan en el navegador y **no prueban una conexión real** a Oracle ni a MongoDB Atlas. Para acreditar el proyecto real se debe ejecutar la aplicación Flask y los scripts SQL en el computador configurado para ello.

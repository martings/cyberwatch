# Cyberwatch · Órbita 01

Soporte de escritorio para usar un Motorola Razr plegado como reloj. La batería portátil entra por arriba y queda detrás del teléfono, bajo una tapa desmontable. Los paneles laterales llevan circuitos en relieve y el nombre «Megas» en OpenDyslexic.

![Conjunto a 45°](conjunto.png)

**[Descargar el diseño completo en ZIP](https://github.com/martings/cyberwatch/archive/refs/heads/main.zip)** · [Modelo OpenSCAD](cyberwatch.scad) · [Impresión](#impresión)

## Medidas del prototipo

| Dispositivo | Ancho | Alto | Espesor |
| --- | ---: | ---: | ---: |
| Razr plegado | 74 mm | 87,5 mm | 15,45 mm |
| Batería portátil | 63 mm | 101 mm | 16,2 mm |

## Personalización

Abrí [cyberwatch.scad](cyberwatch.scad) en OpenSCAD y usá F5. Con `part = "exploded"` se separan la tapa, la batería y el Razr. El reloj de pantalla es ilustrativo. La inclinación inicial es de 45° y el dibujo está diseñado para ese perfil.

Los relieves sobresalen 1,65 mm por lado. El ancho total pasa de 90 a 93,3 mm. Ajustá `relieve` para variar la altura o desactivá `cyber_detail` para ver la cuña lisa. El lateral derecho lleva «Megas» en relieve. Podés editar el texto con `marca`. En la versión bicolor, las letras comparten el filamento de las pistas. El izquierdo lleva una rejilla decorativa.

El logo usa [OpenDyslexic Bold](OpenDyslexic-Bold.otf) con [licencia SIL OFL](OFL-OpenDyslexic.txt). Si trasladás el modelo, llevá el archivo de fuente junto al SCAD.

![Perfil derecho](perfil_derecho.png)
![Perfil izquierdo](perfil_izquierdo.png)

## Impresión

Para un color usá [cuerpo.stl](cuerpo.stl) y [tapa.stl](tapa.stl). Podés pintar las pistas elevadas en cian.

Para dos colores, importá [base_color.stl](base_color.stl) y [pistas.stl](pistas.stl) juntos como partes de un mismo objeto, conservando su origen común. Asigná grafito a la base y cian a las pistas. Imprimí la tapa aparte. Las pistas son fragmentos integrados al cuerpo durante la impresión. El efecto de color es decorativo y no requiere electrónica.

Los STL corresponden a 45°. Si cambiás el ángulo, exportá las piezas de nuevo desde el selector `part`. El encastre físico y las posiciones del USB-C y el lector de huella siguen pendientes de prueba con el equipo real.

## Licencias

El diseño se comparte bajo [CERN-OHL-S-2.0](LICENSE). OpenDyslexic Bold se distribuye bajo [SIL Open Font License 1.1](OFL-OpenDyslexic.txt).

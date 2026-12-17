// SPDX-License-Identifier: CERN-OHL-S-2.0
use <OpenDyslexic-Bold.otf>
// Cyberwatch / Órbita 01 · Medidas en mm. Conjunto de referencia en F5.
/* [Vista] */
part = "assembly"; // [assembly,exploded,body,top_cap,shell,base_color,pistas]
face_angle = 45; // [45:1:88]
cyber_detail = true;
relieve = 1.65; // [1:0.05:2.5]
cian = "#29F2FA";
grafito = "#263646";
placa = "#465D71";
bisel = "#728899";
/* [Dispositivos] */
phone_w = 74;
phone_h = 87.5;
phone_t = 15.45;
battery_w = 63;
battery_h = 101;
battery_t = 16.2;

battery_xy_clearance = 0.5; // holgura por lado
battery_depth_clearance = 0.4;
phone_downshift = 8;        // bateria visible sobre el Razr
port_gap_w = 42;            // medir puertos y conector real
dock_exit_w = 18;           // abertura para el dock USB-C
dock_exit_h = 12;
dock_exit_depth = 28;
dock_exit_v = 5;            // salida por debajo del borde inferior
fingerprint_w = 20;
fingerprint_h = 16;
fingerprint_depth = 1.2;
fingerprint_side = 1;       // reserva en lateral derecho del telefono

side_wall = 3.5;
front_wall = 3.5;
base_wall = 4;
sleeve_wall = 3.2;
top_depth = 22;             // espesor de la cuña en la parte alta
rear_splay = 55;            // apertura de la cuña hacia la base
front_toe = 14;             // pequeño pie delante del telefono
back_wall = 3.2;
peg_w = 4;
peg_n = 5;
peg_length = 10.5;
peg_fit = 0.4;              // holgura total de encastre
cap_clear_v = 2;             // separacion de la tapa sobre el techo
cap_thickness_v = 4;
brand_w = 38;              // placa ciega para logo personal
marca = "Megas";
brand_h = 20;
brand_depth = 0.8;

body_w = max(phone_w+16,battery_w+2*(side_wall+battery_xy_clearance)+10);
body_h = max(battery_h+20,phone_h+phone_downshift+20);
battery_v = body_h/2;
phone_v = battery_v-phone_downshift;
phone_bottom = phone_v-phone_h/2;
cavity_w = battery_w+2*battery_xy_clearance;
cavity_h = battery_h+2*battery_xy_clearance;
pocket_depth = battery_t+battery_depth_clearance;
channel_bottom_v = battery_v-battery_h/2-battery_xy_clearance;
battery_top_v = battery_v+battery_h/2;
socket_x = cavity_w/2+6;
socket_n = -pocket_depth/2;
function cap_bottom_v(n) = body_h+cap_clear_v-n*cos(face_angle)/sin(face_angle);
cap_max_v = cap_bottom_v(-pocket_depth-4.4)+cap_thickness_v;
socket_bottom_v = body_h-peg_length-0.5;
socket_top_v = cap_bottom_v(socket_n)+2.8;
channel_cut_top_v = body_h+top_depth/tan(face_angle)+20;
shelf_w = body_w;
shelf_depth = phone_t+2;
chin_v = phone_bottom-3;

// Coordenadas del perfil de la cuña. n=0 es el plano donde apoya el Razr;
// n negativo apunta hacia la espalda. v crece desde el pie hacia arriba.
front_origin_z = base_wall +
    max(0,pocket_depth*cos(face_angle)-
          (battery_v-battery_h/2)*sin(face_angle)) + 1;
function py(v,n) = v*cos(face_angle)-n*sin(face_angle);
function pz(v,n) = front_origin_z+v*sin(face_angle)+n*cos(face_angle);
top_y = py(body_h,0);
top_z = pz(body_h,0);
rear_y = top_y+top_depth+rear_splay;
brand_y = (top_y+rear_y)/3; // acompana la posicion de la cara lateral
brand_z = top_z/3;
outer_profile = [
    [-front_toe,0],
    [0,front_origin_z],
    [top_y,top_z],
    [top_y+top_depth,top_z],
    [rear_y,0]
];
inner_profile = [
    [py(5,-front_wall-0.4),pz(5,-front_wall-0.4)],
    [py(body_h-5,-front_wall-0.4),pz(body_h-5,-front_wall-0.4)],
    [top_y+top_depth+15,top_z-6],
    [rear_y+10,base_wall+4]
];
chin_profile = [
    [-front_toe+2,0.2],
    [0,front_origin_z-1],
    [py(chin_v+0.8,-2),pz(chin_v+0.8,-2)],
    [py(chin_v+0.8,shelf_depth),pz(chin_v+0.8,shelf_depth)]
];

assert(face_angle>=45 && face_angle<=88);
assert(phone_bottom>=2);
assert(body_w<=260 && rear_y+front_toe<=260);
assert(port_gap_w<cavity_w-8);
assert(fingerprint_side==1 || fingerprint_side==-1);

$fn = 48;

module rounded2d(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}

module panel_pose() {
    translate([0,0,front_origin_z]) rotate([face_angle,0,0]) children();
}

// Extruye un poligono de perfil [profundidad y, altura z] a lo ancho en X.
module yz_prism(profile,w) {
    rotate([0,90,0])
        linear_extrude(height=w,center=true)
            polygon(points=[for(p=profile)[-p[1],p[0]]]);
}

module battery_track_raw() {
    // Pared posterior y guias laterales. La abertura delantera queda al ras.
    translate([0,(channel_bottom_v+body_h)/2,
               -pocket_depth-back_wall/2])
        cube([cavity_w+2*sleeve_wall,
              body_h-channel_bottom_v+2,back_wall],center=true);
    for(sx=[-1,1])
        translate([sx*(cavity_w/2+sleeve_wall/2),
                   (channel_bottom_v+body_h)/2,-pocket_depth/2])
            cube([sleeve_wall,body_h-channel_bottom_v+2,pocket_depth],
                 center=true);
    // Tope inferior: la bateria corre hacia abajo hasta apoyar aqui.
    translate([0,channel_bottom_v-sleeve_wall/2,-pocket_depth/2])
        cube([cavity_w+2*sleeve_wall,sleeve_wall,pocket_depth],center=true);
}

module socket_bosses_raw() {
    for(sx=[-1,1])
        translate([sx*socket_x,body_h-6,socket_n])
            cube([9,12,12],center=true);
}

module socket_cuts_raw() {
    for(sx=[-1,1])
        translate([sx*socket_x,(socket_bottom_v+socket_top_v)/2,socket_n])
            cube([peg_w+peg_fit,socket_top_v-socket_bottom_v,
                  peg_n+peg_fit],center=true);
}

module battery_channel_cut_raw() {
    translate([0,(channel_bottom_v+channel_cut_top_v)/2,
               (-pocket_depth+1)/2])
        cube([cavity_w,channel_cut_top_v-channel_bottom_v,
              pocket_depth+1],center=true);
}

module dock_port_cut_raw() {
    // Abre la base bajo el telefono y la comunica con la cavidad de bateria.
    translate([0,dock_exit_v,-battery_t/2])
        cube([dock_exit_w,dock_exit_depth,dock_exit_h],center=true);
}

module fingerprint_recess_raw() {
    // Isla rebajada sobre la cara frontal, libre para alcanzar el lector lateral.
    translate([fingerprint_side*(phone_w/2-fingerprint_w/2-2),
               phone_bottom+fingerprint_h/2+3,-fingerprint_depth/2])
        cube([fingerprint_w,fingerprint_h,fingerprint_depth+0.2],center=true);
}

module branding_cut_raw() {
    // Vaciado rectangular ciego en la cara lateral derecha.
    translate([body_w/2-brand_depth,
               brand_y-brand_w/2,
               brand_z-brand_h/2])
        cube([brand_depth+0.2,brand_w,brand_h]);
}

module front_chin_raw() {
    // Triangulo continuo bajo el labio, como en la vista lateral del dibujo.
    yz_prism(chin_profile,shelf_w);
    panel_pose() {
        translate([-shelf_w/2,chin_v,0])
            cube([shelf_w,3,shelf_depth]);
        for(sx=[-1,1])
            translate([sx*(phone_w/2+2.7),phone_bottom,5])
                cube([4,6,10],center=true);
    }
}

module body_raw() {
    difference() {
        union() {
            // Volumen exterior continuo, sin patas ni plinto rectangular.
            difference() {
                yz_prism(outer_profile,body_w);
                // Hueco posterior: deja paredes laterales y piso de la cuña.
                yz_prism(inner_profile,body_w-2*side_wall);
                panel_pose() battery_channel_cut_raw();
            }
            panel_pose() battery_track_raw();
            panel_pose() socket_bosses_raw();
            front_chin_raw();

        }
        panel_pose() socket_cuts_raw();
        branding_cut_raw();
        panel_pose() dock_port_cut_raw();
        panel_pose() fingerprint_recess_raw();
    }
}

module top_cap_raw() {
    union() {
        // Dos brazos detienen los extremos de la bateria; centro libre USB.
        for(sx=[-1,1]) {
            translate([sx*(port_gap_w/2+(body_w-port_gap_w)/4),0,0])
                cap_strip(0,-pocket_depth,(body_w-port_gap_w)/2);
            // Espigas que entran verticalmente en los alojamientos laterales.
            translate([sx*socket_x,
                       (body_h-peg_length+cap_bottom_v(socket_n)+2.5)/2,
                       socket_n])
                cube([peg_w,cap_bottom_v(socket_n)+2.5-
                      (body_h-peg_length),peg_n],center=true);
            // Tope bajo la tapa: deja 1 mm sobre la bateria cargada.
            translate([sx*(cavity_w/2-5),
                       (battery_top_v+1+cap_bottom_v(socket_n)+2)/2,
                       socket_n])
                cube([7,cap_bottom_v(socket_n)+2-battery_top_v-1,8],
                     center=true);
        }
        // Puente trasero; no cruza la salida central de los conectores.
        cap_strip(-pocket_depth+0.4,-pocket_depth-4.4,body_w);
    }
}

// Perfil inclinado de cada brazo: queda sobre el techo horizontal a todo angulo.
module cap_strip(n_front,n_back,w) {
    yz_prism([
        [cap_bottom_v(n_front),n_front],
        [cap_bottom_v(n_back),n_back],
        [cap_bottom_v(n_back)+cap_thickness_v,n_back],
        [cap_bottom_v(n_front)+cap_thickness_v,n_front]
    ],w);
}

// Coordenadas de perfil [fondo, altura]. Solo se agrega material por fuera.
// Cada capa nace 0,15 mm dentro del flanco para unirla al cuerpo.
module trazo(p,w=1.35) {
    for(i=[0:len(p)-2]) hull()
        for(j=[i,i+1]) translate(p[j]) circle(d=w,$fn=16);
}
module arco(r,w,a,b) {
    n=ceil((b-a)/3);
    polygon(concat([for(i=[0:n]) let(t=a+(b-a)*i/n) [(r+w/2)*cos(t),(r+w/2)*sin(t)]],
                   [for(i=[n:-1:0]) let(t=a+(b-a)*i/n) [(r-w/2)*cos(t),(r-w/2)*sin(t)]]));
}
module caja(x,y,w,h,c=2) {
    translate([x,y]) polygon([[c,0],[w-c,0],[w,c],[w,h-c],[w-c,h],[c,h],[0,h-c],[0,c]]);
}
module capa(s,h,tono,acento=false) {
    if(is_undef($solo_pistas) || !$solo_pistas || acento)
    color(tono)
    multmatrix([[0,0,s,s*(body_w/2-0.15)],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
    linear_extrude(height=0.15+h*relieve,convexity=12)
    difference() {
        intersection() {
            offset(delta=-2.2) polygon(outer_profile);
            // Adaptar la grafica a la pendiente de la cuna.
            multmatrix([[1,(top_y-85.56)/95.22,0,0],[0,top_z/95.22,0,0],[0,0,1,0],[0,0,0,1]])
                union() children();
        }
        if(s>0) translate([brand_y,brand_z]) square([brand_w+1,brand_h+1],center=true);
    }
}
// La inscripción nace en el fondo del rebaje derecho y comparte el color de las pistas.
module logo_lateral() {
    if(marca != "")
        color(cian)
        multmatrix([[0,0,1,body_w/2-brand_depth-0.15],
                    [1,0,0,brand_y],[0,1,0,brand_z+0.7],[0,0,0,1]])
        linear_extrude(height=brand_depth+0.15+0.48*relieve,convexity=10)
            resize([brand_w*0.84,0],auto=true)
                text(marca,size=10,font="OpenDyslexic:style=Bold",halign="center",valign="center");
}
module flanco(s) {
    if(s>0) logo_lateral();
    // Chapas articuladas con juntas diagonales, zocalo y rejilla trasera.
    capa(s,.43,placa) {
        polygon([[2,5],[14,17],[39,17],[79,57],[76,63],[21,8],[2,8]]);
        polygon([[12,16],[81,85],[88,85],[88,82],[68,62],[68,59],[31,22],[18,22]]);
        polygon([[31,7],[43,19],[61,19],[61,32],[51,32],[26,7]]);
        polygon([[54,35],[76,57],[81,52],[74,45],[62,45],[62,35]]);
        polygon([[79,87],[86,92],[104,92],[112,78],[108,74],[100,83],[90,83],[86,87]]);
        polygon([[114,73],[126,53],[126,42],[111,27],[106,32],[106,46],[113,53],[113,61],[110,64]]);
        polygon([[108,20],[131,43],[148,14],[140,6],[107,6],[102,11]]);
        polygon([[38,5],[45,12],[52,12],[58,18],[101,18],[105,14],[96,5]]);
        translate([96,65]) circle(r=18.8,$fn=12);
        if(s<0) caja(63,21,39,21,3);
    }
    capa(s,.67,"#162432") {
        translate([96,65]) circle(r=16.7,$fn=96);
        polygon([[115,19],[131,35],[143,14],[138,9],[113,9],[113,17]]);
        trazo([[19,18],[26,18],[75,67]],3.8);
        trazo([[46,8],[94,8],[101,15]],3);
        if(s<0) caja(66,24,33,15,2);
    }
    capa(s,.82,bisel) {
        translate([96,65]) {
            for(a=[15:90:285]) arco(17.6,1.1,a,a+40);
            for(a=[0:30:330]) rotate(a) translate([11.2,0]) square([1.8,.85],center=true);
            circle(r=7.8,$fn=12);
        }
        for(i=[0:4]) trazo([[117+4*i,12],[127+3*i,22-i]],1.6);
        for(p=[[48,15],[88,89],[104,86],[146,10],[111,23],[52,28]])
            translate(p) difference(){circle(r=1.65,$fn=6);circle(r=.76,$fn=6);}
        for(i=[0:4]) trazo([[54+3.3*i,13],[56+3.3*i,15]],1);
        if(s<0) for(i=[0:6]) trazo([[69+i*3.8,27],[74+i*3.8,36]],1.35);
    }
    capa(s,.91,"#101D2B") translate([96,65]) circle(r=6.3,$fn=64);
    capa(s,1,cian,true) {
        translate([96,65]) {
            for(a=[-32,88,208]) arco(14.6,2.15,a,a+99);
            arco(9.25,1.05,25,170);
            arco(9.25,1.05,205,350);
            circle(r=2.6,$fn=6);
        }
        trazo([[10,12],[25,12],[69,56],[77,56],[82.5,61.5]],1.65);
        trazo([[19,18],[26,18],[75,67],[81,67]],1.05);
        trazo([[58,58],[88,88],[98,88],[103,83]],1.35);
        trazo([[110.5,65],[115,65],[123,51],[123,44],[107,28],[107,20],[96,9],[71,9]],1.6);
        trazo([[112,59],[118,49],[118,45],[108,35]],1);
        trazo([[116,7],[141,7],[150,16]],1.45);
        trazo([[59,21],[59,28],[63,32]],1.15);
        for(p=[[10,12],[58,58],[71,9],[112,59],[59,21],[103,83]]) translate(p) circle(r=1.45);
        for(i=[0:2]) trazo([[36+i*4,10],[40+i*4,14]],1.55);
        if(s<0) trazo([[67,22],[95,22],[101,28]],1.1);
    }
}
module carcasa() {
    color(grafito) render(convexity=12) body_raw();
    if(cyber_detail) for(s=[-1,1]) flanco(s);
}

// Los dos STL de color comparten origen. Las pistas penetran 0,15 mm en la pared.
module pistas() {
    if(cyber_detail) let($solo_pistas=true) for(s=[-1,1]) flanco(s);
}

// Maqueta del teléfono y la batería para la vista de montaje.
module reloj() {
    color("#0B1724") linear_extrude(phone_t) rounded2d(phone_w,phone_h,6);
    translate([0,0,phone_t]) {
        color("#102938") linear_extrude(.12) rounded2d(phone_w-4,phone_h-5,5);
        color(cian) translate([0,6,.13]) linear_extrude(.1)
            text("20:45",size=15,halign="center",valign="center",font="Arial:style=Bold");
        color("#8DACBA") translate([0,-9,.13]) linear_extrude(.1)
            text("C Y B E R   /   0 1",size=3,halign="center",valign="center");
        for(x=[11,25]) translate([x,-31,.15]) {
            color(bisel) cylinder(d=12,h=.55);
            color("#081321") cylinder(d=10,h=.8);
            color("#274753") cylinder(d=5,h=.9);
        }
    }
}
module armado(lift=0) {
    carcasa();
    panel_pose() {
        color(placa) translate([0,lift,0]) render() top_cap_raw();
        if($preview) {
            color("#596E78") translate([0,battery_v+lift*.53,-battery_t-.12])
                linear_extrude(battery_t) rounded2d(battery_w,battery_h,5);
            translate([0,phone_v,.07+lift*.5]) reloj();
        }
    }
}
if(part=="assembly") armado();
else if(part=="exploded") armado(40);
else if(part=="body") carcasa();
else if(part=="pistas") pistas();
else if(part=="base_color") difference() { carcasa(); pistas(); }
else if(part=="shell") {
    carcasa();
    panel_pose() color(placa) render() top_cap_raw();
}
else if(part=="top_cap") translate([0,0,cap_max_v]) rotate([-90,0,0]) top_cap_raw();
else assert(false,str("Pieza desconocida ",part));

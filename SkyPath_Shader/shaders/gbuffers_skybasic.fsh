#version 120

// El cielo completo (Sol, Luna y estrellas) se dibuja en composite.fsh.
// Este paso solo rellena el fondo; composite sobreescribe los pixels de cielo.

varying vec3 worldPos;

void main() {
    gl_FragColor = vec4(0.01, 0.015, 0.035, 1.0);
}

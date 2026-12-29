#version 120

uniform mat4 gbufferModelViewInverse;
varying vec3 worldPos;

void main() {
    gl_Position = ftransform();
    vec4 viewPos = gl_ModelViewMatrix * gl_Vertex;
    worldPos = (gbufferModelViewInverse * viewPos).xyz;
}
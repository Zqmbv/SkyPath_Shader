#version 120

#include "sun_math.glsl"

uniform sampler2D texture;
uniform sampler2D lightmap;
uniform int worldTime;

varying vec2 texcoord;
varying vec2 lmcoord;
varying vec4 glcolor;
varying vec3 worldNormal;

void main() {
    vec4 color = texture2D(texture, texcoord) * glcolor;
    if (color.a < 0.1) discard;

    vec3 sunDir = getSunDirection(worldTime);
    vec3 moonDir = getMoonDirection(worldTime);
    vec2 ecl = getEclipseFactors(worldTime);

    float dayFactor = smoothstep(-0.10, 0.20, sunDir.y)
                    * (1.0 - 0.85 * ecl.x);
    float nightFactor = 1.0 - smoothstep(-0.20, 0.08, sunDir.y);

    float NdotL = max(dot(worldNormal, sunDir), 0.0);
    float NdotM = max(dot(worldNormal, moonDir), 0.0);
    float skyLight = lmcoord.y;

    vec3 blockLight = texture2D(lightmap, vec2(lmcoord.x, 0.05)).rgb;
    vec3 ambient = vec3(0.35, 0.38, 0.45) * skyLight * mix(0.25, 1.0, dayFactor);
    vec3 direct = vec3(0.85, 0.82, 0.75) * NdotL * skyLight * dayFactor
                * (1.0 - 0.95 * ecl.x);
    vec3 moonlight = vec3(0.30, 0.38, 0.58) * NdotM * skyLight * nightFactor * 0.45
                   * (1.0 - 0.85 * ecl.y);

    color.rgb *= (ambient + direct + moonlight + blockLight);
    gl_FragColor = color;
}

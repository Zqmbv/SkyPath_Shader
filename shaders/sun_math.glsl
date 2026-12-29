// =====================================================================
//  SolarShader - nucleo astronomico compartido
//  Los valores se editan en: Opciones -> Shaders -> Solar Shader
// =====================================================================

// worldTime = hora del dia (0..24000), worldDay = numero de dia.
uniform int worldDay;

// 0 = declinacion manual (slider DECLINATION)
// 1 = declinacion calculada desde el dia del ano (slider DAY_OF_YEAR)
#define USE_DAY_OF_YEAR 0 // [0 1]

// Dia del año: 1 = 1 ene, 80 = 21 mar, 172 = 21 jun, 266 = 23 sep, 355 = 21 dic
#define DAY_OF_YEAR 80 // [1 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 175 180 185 190 195 200 205 210 215 220 225 230 235 240 245 250 255 260 265 270 275 280 285 290 295 300 305 310 315 320 325 330 335 340 345 350 355 360 365]

// Declinacion solar en grados (paso 0.1)
#define DECLINATION 0.0 // [-23.0 -22.0 -21.0 -20.0 -19.0 -18.0 -17.0 -16.0 -15.0 -14.0 -13.0 -12.0 -11.0 -10.0 -9.0 -8.0 -7.0 -6.0 -5.0 -4.0 -3.0 -2.0 -1.0 0.0 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.0 9.0 10.0 11.0 12.0 13.0 14.0 15.0 16.0 17.0 18.0 19.0 20.0 21.0 22.0 23.0]

// Latitud del observador en grados (paso 0.1): -90 polo sur, +90 polo norte
#define LATITUDE 45.0 // [-90.0 -89.0 -88.0 -87.0 -86.0 -85.0 -84.0 -83.0 -82.0 -81.0 -80.0 -79.0 -78.0 -77.0 -76.0 -75.0 -74.0 -73.0 -72.0 -71.0 -70.0 -69.0 -68.0 -67.0 -66.0 -65.0 -64.0 -63.0 -62.0 -61.0 -60.0 -59.0 -58.0 -57.0 -56.0 -55.0 -54.0 -53.0 -52.0 -51.0 -50.0 -49.0 -48.0 -47.0 -46.0 -45.0 -44.0 -43.0 -42.0 -41.0 -40.0 -39.0 -38.0 -37.0 -36.0 -35.0 -34.0 -33.0 -32.0 -31.0 -30.0 -29.0 -28.0 -27.0 -26.0 -25.0 -24.0 -23.0 -22.0 -21.0 -20.0 -19.0 -18.0 -17.0 -16.0 -15.0 -14.0 -13.0 -12.0 -11.0 -10.0 -9.0 -8.0 -7.0 -6.0 -5.0 -4.0 -3.0 -2.0 -1.0 0.0 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.0 9.0 10.0 11.0 12.0 13.0 14.0 15.0 16.0 17.0 18.0 19.0 20.0 21.0 22.0 23.0 24.0 25.0 26.0 27.0 28.0 29.0 30.0 31.0 32.0 33.0 34.0 35.0 36.0 37.0 38.0 39.0 40.0 41.0 42.0 43.0 44.0 45.0 46.0 47.0 48.0 49.0 50.0 51.0 52.0 53.0 54.0 55.0 56.0 57.0 58.0 59.0 60.0 61.0 62.0 63.0 64.0 65.0 66.0 67.0 68.0 69.0 70.0 71.0 72.0 73.0 74.0 75.0 76.0 77.0 78.0 79.0 80.0 81.0 82.0 83.0 84.0 85.0 86.0 87.0 88.0 89.0 90.0]

// Fase lunar: -1 = automatica (ciclo Minecraft de 8 dias), 0.00..1.00 = manual
// 0.00 = nueva, 0.25 = cuarto creciente, 0.50 = llena, 0.75 = cuarto menguante
#define MOON_PHASE -1.0 // [-1.0 0.00 0.01 0.02 0.03 0.04 0.05 0.06 0.07 0.08 0.09 0.10 0.11 0.12 0.13 0.14 0.15 0.16 0.17 0.18 0.19 0.20 0.21 0.22 0.23 0.24 0.25 0.26 0.27 0.28 0.29 0.30 0.31 0.32 0.33 0.34 0.35 0.36 0.37 0.38 0.39 0.40 0.41 0.42 0.43 0.44 0.45 0.46 0.47 0.48 0.49 0.50 0.51 0.52 0.53 0.54 0.55 0.56 0.57 0.58 0.59 0.60 0.61 0.62 0.63 0.64 0.65 0.66 0.67 0.68 0.69 0.70 0.71 0.72 0.73 0.74 0.75 0.76 0.77 0.78 0.79 0.80 0.81 0.82 0.83 0.84 0.85 0.86 0.87 0.88 0.89 0.90 0.91 0.92 0.93 0.94 0.95 0.96 0.97 0.98 0.99 1.00]

// Orbita lunar real:
// 0 = la Luna se mantiene en el antipodo del Sol (solo "llena" real)
// 1 = la Luna orbita la Tierra: cada fase tiene su posicion y hay eclipses
#define REAL_MOON_ORBIT 0 // [0 1]

// Tamano angular de los discos (radianes aproximados)
#define SUN_SIZE 0.035 // [0.010 0.015 0.020 0.025 0.030 0.035 0.040 0.045 0.050 0.055 0.060 0.065 0.070 0.075 0.080]
#define MOON_SIZE 0.040 // [0.010 0.015 0.020 0.025 0.030 0.035 0.040 0.045 0.050 0.055 0.060 0.065 0.070 0.075 0.080]

// Cielo estelar con posiciones reales (J2000)
#define SHOW_STARS 1 // [0 1]
#define STAR_BRIGHTNESS 1.5 // [0.0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 1.1 1.2 1.3 1.4 1.5 1.6 1.7 1.8 1.9 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8 2.9 3.0]

const float PI = 3.141592653589793;
const float OBLIQUITY_DEG = 23.44;

// Longitud ecliptica del Sol. Con USE_DAY_OF_YEAR se usa el calendario;
// si no, se estima a partir de la declinacion introducida a mano.
float solarLongitude() {
    #if USE_DAY_OF_YEAR == 1
        return (2.0 * PI / 365.0) * (284.0 + float(DAY_OF_YEAR));
    #else
        float d = clamp(radians(DECLINATION), -radians(OBLIQUITY_DEG), radians(OBLIQUITY_DEG));
        return asin(clamp(sin(d) / sin(radians(OBLIQUITY_DEG)), -1.0, 1.0));
    #endif
}

float getEffectiveDeclinationDeg() {
    #if USE_DAY_OF_YEAR == 1
        return degrees(asin(sin(radians(OBLIQUITY_DEG)) * sin(solarLongitude())));
    #else
        return DECLINATION;
    #endif
}

// Asension recta del Sol (radianes). Permite que las estrellas se desplacen
// estacionalmente respecto al Sol, como en el cielo real.
float getSunRightAscension() {
    float lam = solarLongitude();
    float eps = radians(OBLIQUITY_DEG);
    return atan(cos(eps) * sin(lam), cos(lam));
}

// Angulo horario solar: 0 = mediodia solar, -PI/2 = amanecer, +PI/2 = atardecer
float sunHourAngle(int timeTicks) {
    return (float(timeTicks) - 6000.0) / 24000.0 * 2.0 * PI;
}

// Hora sideral local = angulo horario del Sol + AR del Sol
float localSiderealTime(int timeTicks) {
    return sunHourAngle(timeTicks) + getSunRightAscension();
}

// Pasa de coordenadas ecuatoriales (AR, dec) a horizontales locales.
// Devuelve (Este, Arriba, Sur) = (+X, +Y, +Z) en los ejes de Minecraft.
mat3 equatorialToWorld(float lst, float lat) {
    float sT = sin(lst);
    float cT = cos(lst);
    float sP = sin(lat);
    float cP = cos(lat);

    mat3 m;
    m[0] = vec3(-sT, cP * cT, sP * cT);
    m[1] = vec3( cT, cP * sT, sP * sT);
    m[2] = vec3( 0.0, sP,    -cP);
    return m;
}

vec3 equatorialVector(float raDeg, float decDeg) {
    float ra = radians(raDeg);
    float dec = radians(decDeg);
    return vec3(cos(dec) * cos(ra), cos(dec) * sin(ra), sin(dec));
}

// Vector ecuatorial del Sol, compartido por Sol y Luna.
vec3 getSunEquatorial() {
    float ra = getSunRightAscension();
    float dec = radians(getEffectiveDeclinationDeg());
    return vec3(cos(dec) * cos(ra), cos(dec) * sin(ra), sin(dec));
}

vec3 getSunDirection(int timeTicks) {
    mat3 m = equatorialToWorld(localSiderealTime(timeTicks), radians(LATITUDE));
    return normalize(m * getSunEquatorial());
}

// Ciclo continuo de fase en [0,1): 0 = nueva, 0.5 = llena.
// Recibe dias absolutos (worldDay + worldTime/24000).
// Base continua: nueva al mediodia del dia 4, llena a la medianoche
// del dia 0. Periodo de 7 dias entre nuevas (3.5 entre nueva y llena).
// Al no reiniciarse cada amanecer, la Luna no "aparece" de golpe.
float getMoonPhaseCycle(float days) {
    float base = fract((days - 4.25) / 7.0);
    if (MOON_PHASE < 0.0) return base;

    float p = clamp(MOON_PHASE, 0.0, 1.0);
    // Mitad "llena" del ciclo: el desplazamiento se mide desde 0.5.
    float fullHalf = step(0.25, p) * (1.0 - step(0.75, p));
    float offset = mix(p - floor(p + 0.25), p - 0.5, fullHalf);
    return fract(base + offset);
}

// Instante del dia en que una fase manual alcanza su alineacion exacta:
// nueva = mediodia (0.25), cuarto creciente = atardecer (0.50),
// llena = medianoche (0.75), cuarto menguante = amanecer (0.00).
float phaseAnchorTime(float phase) {
    return fract(0.25 + phase);
}

// Fase que se VE y la posicion orbital usan esta misma funcion.
// Manual: el slider manda directamente; 1.00 equivale a 0.00 (nueva)
// y 0.50 es llena. Ademas avanza 1/7 de ciclo por dia, sin saltos.
float getMoonIlluminationPhase(float days) {
    if (MOON_PHASE < 0.0) return getMoonPhaseCycle(days);

    float p = fract(clamp(MOON_PHASE, 0.0, 1.0));
    float anchor = phaseAnchorTime(p);
    float dayFrac = fract(days);
    // Diferencia envuelta a [-0.5, 0.5): evita un salto al pasar de dia.
    float dt = dayFrac - anchor;
    dt -= floor(dt + 0.5);
    return fract(p + dt / 7.0);
}

// Posicion de la Luna en coordenadas ecuatoriales.
// elong = 0 -> nueva (junto al Sol), elong = PI -> llena (antipodo).
vec3 getMoonEquatorial(float days) {
    #if REAL_MOON_ORBIT == 1
        float elong = 2.0 * PI * getMoonIlluminationPhase(days);
        vec3 eqSun = getSunEquatorial();
        float eps = radians(OBLIQUITY_DEG);
        vec3 eclPole = vec3(0.0, -sin(eps), cos(eps));
        vec3 east = normalize(cross(eclPole, eqSun));
        vec3 north = normalize(cross(eqSun, east));
        // Inclinacion minima para que los eclipses puedan ser totales.
        float beta = radians(0.08) * sin(2.0 * PI * days / 173.31);
        return normalize(cos(beta) * (cos(elong) * eqSun + sin(elong) * east)
                       + sin(beta) * north);
    #else
        return -getSunEquatorial();
    #endif
}

// Direccion de la Luna. Con REAL_MOON_ORBIT = 0 sigue siendo el antipodo.
vec3 getMoonDirection(int timeTicks) {
    mat3 m = equatorialToWorld(localSiderealTime(timeTicks), radians(LATITUDE));
    float days = float(worldDay) + float(timeTicks) / 24000.0;
    return normalize(m * getMoonEquatorial(days));
}

// x = intensidad de eclipse solar, y = intensidad de eclipse lunar.
vec2 getEclipseFactors(int timeTicks) {
    #if REAL_MOON_ORBIT == 1
        vec3 sun = getSunDirection(timeTicks);
        vec3 moon = getMoonDirection(timeTicks);

        float sep = acos(clamp(dot(sun, moon), -1.0, 1.0));
        float sr = SUN_SIZE;
        float mr = MOON_SIZE;
        // Solapamiento de los dos discos. Si la Luna es menor queda un
        // anillo (anular) y el oscurecimiento es mucho mas debil.
        float overlap = 1.0 - smoothstep(abs(sr - mr), sr + mr, sep);
        float isTotal = step(sr, mr);
        float solar = overlap * mix(0.35, 1.0, isTotal);

        float shadowSep = acos(clamp(dot(moon, -sun), -1.0, 1.0));
        float umbraR = MOON_SIZE * 1.35;
        float penumbraR = MOON_SIZE * 2.20;
        float lunar = 1.0 - smoothstep(umbraR, penumbraR, shadowSep);
        return vec2(solar, lunar);
    #else
        return vec2(0.0);
    #endif
}

// El catalogo estelar (posiciones reales J2000) esta en composite.fsh.
// Ahi se proyecta cada estrella usando equatorialToWorld() y la hora sideral.

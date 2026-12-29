SOLAR SHADER - GUIA RAPIDA
==========================

En el juego: Opciones -> Calidad/Video -> Shaders -> Solar Shader -> "Opciones".

USE_DAY_OF_YEAR (0/1)
  0 = usas el slider DECLINATION a mano.
  1 = la declinacion se calcula sola segun DAY_OF_YEAR.

Controles: DAY_OF_YEAR, DECLINATION, LATITUDE, MOON_PHASE, SUN_SIZE,
MOON_SIZE y STAR_BRIGHTNESS son BARRAS DESLIZABLES (se arrastran con el
raton, como "Distancia de renderizado"). Solo USE_DAY_OF_YEAR y SHOW_STARS
siguen siendo botones de clic, porque son interruptores de 0/1.

DAY_OF_YEAR (1, 5, 10, ... 365; paso 5 dias, arrastrable)
  1 = 1 ene | 80 = 21 mar (0 grados) | 170/175 = 21 jun (+23.44)
  265/270 = 23 sep (0 grados) | 355 = 21 dic (-23.44).

DECLINATION (-23.0 .. +23.0, paso 1 grado, arrastrable)
  Declinacion solar manual. Se ignora si USE_DAY_OF_YEAR = 1.
  Para los extremos exactos (+/-23.44) usa DAY_OF_YEAR = 170 o 355.

LATITUDE (-90 .. +90, paso 1 grado, arrastrable)
  Latitud del observador. -90 polo sur, 0 ecuador, +90 polo norte.

SUN_SIZE / MOON_SIZE
  Tamano angular real de los discos (radianes). La Luna se dibuja
  siempre con MOON_SIZE, sin agrandarla artificialmente:
  - MOON_SIZE > SUN_SIZE  -> ECLIPSE TOTAL. El Sol queda cubierto,
    aparece la corona y el cielo se oscurece mucho. Por defecto
    Moon 0.040 y Sun 0.035.
  - MOON_SIZE < SUN_SIZE  -> ECLIPSE ANULAR. Queda un anillo de Sol,
    apenas hay oscurecimiento y NO hay corona. Baja MOON_SIZE a
    0.030 o sube SUN_SIZE para verlo.

SHOW_STARS (0/1)
  739 estrellas repartidas por todo el cielo, sin banda galactica:
  519 reales del catalogo Yale/BSC (hasta magnitud 4.0, con posiciones
  y colores reales) + 220 estrellas tenue distribuidas uniformemente.
  Incluye cinturon de Orion, Osa Mayor, Polaris, Casiopea, Cisne,
  Cruz del Sur, Sirius, Vega, Arcturus, etc. Se desplazan con la
  hora sideral y con la epoca del ano. El brillo vuelve a ser el del
  catalogo: se calcula desde la magnitud real (b = 10^(-0.4*(mag-0.5))),
  asi Sirius, Vega o Rigel destacan sobre las de magnitud 4. El tamano
  y el tono (indice B-V) tambien salen del catalogo.

STAR_BRIGHTNESS (0.0 .. 3.0, paso 0.1)
  Multiplicador global del brillo del catalogo. Por defecto 1.5.

MOON_PHASE (mejorado)
  -1 = fase automatica continua: ciclo de 7 dias, nueva al mediodia
  del dia 4 y llena a la medianoche del dia 0. Es continuo: no se
  reinicia al amanecer, asi que la Luna sale poco a poco por el
  horizonte y no "aparece" de golpe.
  0.00 (o 1.00) nueva | 0.25 cuarto creciente | 0.50 llena |
  0.75 cuarto menguante.
  Si eliges un valor manual, ESE valor es la fase que se ve Y la
  posicion de la Luna: mueve la barra y cambia al instante la iluminacion
  y el lugar del disco. No hay desincronizacion entre fase y orbita.
  La fase avanza suavemente 1/7 de ciclo por dia, sin saltos al amanecer.
  Alineaciones exactas del valor manual: nueva al mediodia (0.25),
  creciente al atardecer (0.50), llena a la medianoche (0.75),
  menguante al amanecer (0.00).
  El dia de Minecraft empieza al amanecer (worldTime = 0): mediodia =
  6000 ticks y medianoche = 18000 ticks.
  El terminador va alineado con la ecliptica, las maria (Imbrium,
  Serenitatis, Tranquillitatis, Crisium...) quedan fijas en el globo
  lunar, con crateres, rayos tipo Tycho, oscurecimiento del limbo y
  luz terrestre azulada en la cara oscura.
  Resplandor: halo cercano + aureola media + bloom amplio, con color
  calido cuando la Luna esta llena y azulado cuando es creciente.
  Se apaga gradualmente bajo el horizonte.

REAL_MOON_ORBIT (0/1)  -- NUEVO
  0 = la Luna esta siempre en el antipodo del Sol (como antes).
  1 = orbita lunar real alrededor de la Tierra:
      - La Luna SOLO esta en el antipodo cuando es llena.
      - Cada fase tiene su posicion: nueva junto al Sol, cuarto
        creciente a 90 grados al este, llena a 180 grados, cuarto
        menguante a 90 grados al oeste. La Luna se adelanta al Sol
      unos 45 grados por dia de Minecraft, asi que no se queda
      "pegada" a el: se ve como lo alcanza y lo sobrepasa.
      - El paso exacto ocurre siempre en el meridiano: ECLIPSE SOLAR
        al mediodia (0.25) y ECLIPSE LUNAR a la medianoche (0.75).
        Las fases parciales son simetricas alrededor de esos instantes.
      - LUNA NUEVA -> ECLIPSE SOLAR: orden de capas CORONA -> SOL ->
        LUNA. En parcial se ven a la vez el Sol y la Luna; la Luna
        adopta casi el color del cielo y el disco solar se va
        recortando por el lado que tapa. Si MOON_SIZE > SUN_SIZE
        llega la TOTALIDAD: desaparece la fotosfera y su halo, y
        queda la corona con rayos. Si MOON_SIZE < SUN_SIZE queda
        un ANILLO, el cielo apenas se oscurece y no hay corona.
        En la totalidad se ven las estrellas mas brillantes.
      - LUNA LLENA -> ECLIPSE LUNAR: la sombra de la Tierra se calcula
        sobre cada punto del disco. Primero aparece la penumbra
        (oscurecimiento suave), despues la umbra: la Luna se tiñe
        de rojo cobrizo conservando maria y crateres, hasta la
        totalidad. Tambien parcial -> total -> parcial.
      - En ambos casos la iluminacion del terreno reacciona.
  Para ver los eclipses pon MOON_PHASE = -1 (automatico) y mira al
  mediodia del dia 4 (solar) o a la medianoche del dia 0 (lunar).
  Tambien puedes fijar MOON_PHASE = 0.00 (solar, mediodia) o 0.50
  (lunar, medianoche); la Luna seguira avanzando antes y despues.

Nota: el archivo SolarShader.txt guarda tu configuracion. Si editas los
valores a mano, respeta los pasos indicados arriba para que el juego
los reconozca como posiciones validas de las barras.

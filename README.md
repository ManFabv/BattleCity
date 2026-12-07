# UNL PVJ3 Actividad 5 Final en Godot Engine #
**Version del documento 0.1.0** (igual a `config/version` de `project.godot`; `1.0.0` en la entrega)
**12/11/2026**

## Itch.io ##
[Battle City UNL](https://manfabv.itch.io/battle-city-unl) (se juega en el navegador)

## Idea ##
**Recreacion del juego Battle City de NES en Godot Engine** *(ver seccion referencias para un gameplay)*
La idea principal es recrear el clasico de NES para mejorar mi comprension de Godot como engine para juegos **ademas de añadir conceptos de Twin Stick Shooter y 3D**.

## Concepto de juego ##
El jugador se pone a los mandos de un tanque que debe defender a su base del ataque de sucesivas oleadas de enemigos a traves de una serie de niveles de creciente dificultad

## Caracteristicas principales ##
A continuacion pasaremos a detallar algunas de las caracteristicas del juego

#### **Jugador** ####
El jugador controla un tanque que cuenta con la posibilidad de disparar para eliminar a los enemigos del nivel antes que ellos destruyan su base.

Comportamiento:
* El tanque se mueve en cualquier direccion y apunta de forma independiente (twin stick): con el mouse o con el stick derecho. *(Cambio respecto al GDD evaluado: el original movia en 4 direcciones.)*
* La interfaz usa una resolucion base de 1920 x 1080, escala con `canvas_items` y se expande con `expand` para adaptarse a distintas resoluciones y proporciones. La ventana inicial usa 1280 x 720 para ajustarse a pantallas menores.

Vidas:
* El tanque del jugador cuenta con una cantidad limitada de *"vidas o intentos"*
* Cada vida tiene puntos de vida (3, 4 o 5 segun el nivel de mejora del tanque). Cada disparo enemigo que acierta quita entre 1 y 3 puntos segun el tipo de enemigo; al llegar a 0 el jugador pierde esa vida. *(Cambio respecto al GDD evaluado: decia que cada acierto quitaba una vida.)*

Diferentes tipos de disparo segun su nivel de mejora (la estrella sube de nivel), con municion ilimitada:
* Nivel 0 (lento): proyectil lento, 1 de daño, 0.5 s entre disparos *(el efecto grafico del proyectil esta pendiente, opcional)*.
* Nivel 1 (normal): 2 de daño, 0.25 s entre disparos.
* Nivel 2 (doble rapido): dos cañones, 3 de daño, 0.125 s entre disparos.

Estado de vida critica *(pendiente, opcional)*:
* Cuando la vida del tanque baje de un umbral configurable, se activara un efecto grafico de energia como advertencia. Jugador y enemigos usaran el mismo criterio (un umbral de vida por arquetipo). *(Cambio: el GDD hablaba de vidas para el jugador y de disparos para los enemigos; el disparo cargado se quito.)*

Punto de inicio del jugador:
* Cada vez que inicie un nivel o el jugador pierda una vida (si todavia le queda alguna), volvera a reaparecer en el mismo punto.
* Al perder una vida, el jugador debera esperar un lapso de tiempo para reaparecer. Los enemigos siguen moviendose

#### **Enemigos** ####
Hay tres tipos de enemigos (normal, pesado y lento) con diferente vida, velocidad de movimiento, daño y cadencia de disparo

Comportamiento:
* Los enemigos se mueven por el mapa aleatoriamente y disparando a intervalos de tiempo
* Cada enemigo tiene un rango de vision configurable, que se ve en el editor como un anillo alrededor del tanque

Vida:
* Los enemigos cuentan con una cantidad limite de disparos que puede recibir de parte del jugador

Estado de vida critica *(pendiente, opcional)*:
* El mismo efecto y el mismo criterio de umbral que el jugador.

Generacion:
* Cada nivel define una linea de tiempo de enemigos: que tipo, cuantos segundos despues del anterior y en que punto, fijo o aleatorio entre los del nivel. Un maximo de enemigos vivos a la vez frena la linea de tiempo.

#### **Niveles** ####
Los niveles son gridmaps con un suelo, con diferentes tipos de elementos que el jugador puede usar para su ventaja
* Roca: no se puede atravesar ni se destruye con disparos
* Ladrillo: se rompe con los disparos
* Agua: no se puede atravesar
* Vegetacion: se puede atrasevar

#### **Base** ####
Es un punto fijo en el mapa que el jugador debera defender impidiendo que los enemigos le disparen

Vida:
* La base estara resguardada con ladrillos que los enemigos deberan atravesar antes de disparar al centro
* El centro de la base solo soporta un disparo enemigo
* Si los enemigos destruyen la base, se pierde la partida *(cambio: el GDD decia que el nivel se reiniciaba y se perdia una vida)*

#### **Power-ups** ####
Cada nivel tiene un listado de power-ups que aparecen aleatoriamente en el mapa (cada cierto intervalo y con un maximo a la vez, configurables por nivel)
* Escudo: para el tanque con limite de tiempo
* Escudo: para la base con limite de tiempo
* Eliminar: todos los enemigos actualmente en el nivel
* Estrella: sube de nivel al tanque (mejora sus stats, vida y arma); en el nivel maximo le rellena la vida
* Velocidad: aplica un modificador que aumenta la velocidad del tanque; tomar otro mientras dura lo reemplaza y reinicia la duracion (no se acumula)

## Flujo de juego ##
Menu principal → Nueva partida → nivel 1 → nivel 2 → nivel 3 → victoria. Cada nivel ganado se guarda (nivel de juego y mejora del tanque) y "Continuar" retoma desde ahi. Perder (base destruida o sin vidas) lleva a la pantalla de derrota, desde donde se reintenta el mismo nivel con el tanque en su primer nivel. Pausa con Esc, P o Start en cualquier momento del nivel, incluso mientras el jugador espera para reaparecer. Opciones: volumen de musica y efectos, guardado entre sesiones. En el nivel, un HUD muestra las vidas y los enemigos que faltan eliminar (desde el total del nivel hacia 0); con gamepad el cursor del mouse se oculta.

## Controles ##
| Accion | Teclado y mouse | Gamepad |
|---|---|---|
| Moverse | WASD o flechas | stick izquierdo |
| Apuntar | mouse | stick derecho |
| Disparar | click izquierdo (mantener) | gatillo derecho (mantener) |
| Pausa | Esc o P (en el navegador, Esc sale de pantalla completa) | Start |
| Navegar los menus | mouse, flechas y Enter | cruceta o stick izquierdo y boton A |

## Objetivos ##
El jugador debera defender su base (un objeto fijo en el mapa) de las sucesivas oleadas de enemigos que iran apareciendo el nivel hasta superar todos los niveles.
* Victoria: Si derrota a todos los enemigos del nivel
* Derrota: Si pierde todas sus vidas o si algun enemigo le dispara al centro de la base

## Desafios ##
El jugador debera defender su base de los ataques enemigos y tratar que los enemigos no destruyan su tanque para asi sobrevivir todas las oleadas de enemigos del nivel para avanzar al siguiente.

## Genero ##
Juego de accion Twin Stick Shooter 3D con vista Top-Down

## Edicion de niveles desde el editor ##
Todo se ajusta desde el Inspector, sin abrir scripts:
* Cada nivel es una escena `world_NN.tscn` heredada de `world_base.tscn`: layout (gridmaps), props, spawn points, linea de tiempo de enemigos, vidas, lista de power-ups, intervalo y maximo simultaneo, todo exportado.
* La aleatoriedad se define con datos: cada entrada de la linea de tiempo elige un spawn point fijo o uno al azar, y el spawner de power-ups elige escena y punto libre al azar entre los configurados.
* Stats, vida, arma y color de cada tipo de tanque y de cada nivel de mejora del jugador son recursos en su escena.
* Ayudas visuales (`@tool`): cada spawn point muestra su id sobre si mismo, cada enemigo muestra su rango de vision como un anillo, y los spawn managers marcan con un aviso configuraciones invalidas (ids repetidos o inexistentes, entradas sin escena, slots vacios).

## Arquitectura (una linea por sistema) ##
* `BaseEvent`, `TimerManagerResource`, `TintedMaterialsResource`, `AudioSettingsResource` y `GameProgressResource`: servicios compartidos como `Resource` inyectados por export (sin autoloads). Los eventos anuncian hechos; cada listener decide.
* `GameManager` (raiz de `game.tscn`): carga las opciones (`user://settings.cfg`) y la partida guardada (`user://save.cfg`) antes que cualquier sistema.
* `SceneManager`: unico dueño de la escena activa y de la pausa; cada cambio pasa por la pantalla de carga con fade.
* `GameResultController`: decide victoria o derrota una vez, guarda el progreso en ese instante, congela el nivel y muestra el cartel del resultado.
* `SpawnManager` + estrategias Once (base), Lives (jugador), Timeline (enemigos) e Interval (power-ups), configuradas por nivel.
* `EntityLevelManager`: configura stats, vida, arma y color de cada nivel de una entidad; el root solo orquesta.
* `Weapon` + `WeaponConfig`: el tipo de arma es una escena con sus cañones; cadencia, velocidad, daño y vida del proyectil son datos del `WeaponConfig`.
* Mundo: `world_base.tscn` con todo lo comun (HUD y carteles incluidos) y un `world_NN.tscn` heredado por nivel (layout, spawn points, configs, navmesh); hay tres niveles.
## Política de Colaboración con IA ##
Este proyecto utiliza Inteligencia Artificial como consultor, herramienta de brainstorming y para implementar los refactors que yo decido aplicar. La arquitectura, las decisiones de diseño, la decisión de qué refactors aplicar, la integración final del código y la optimización del sistema son responsabilidad del autor.

Mi flujo de desarrollo incluye:
* Brainstorming: exploración de alternativas y detección de posibles mejoras.
* Validación de restricciones: análisis de ventajas y desventajas de mis diseños específicos.
* Revisión puntual: contraste de errores o riesgos antes de integrar un cambio.
* Implementacion de refactors o simplificaciones: primero analizo yo cuales mejoras puedo aplicar y despues dejo que la IA las implemente, de a una tarea; reviso cada cambio antes de integrarlo.
* Consulta de metodos y API del engine: es el uso mas extensivo que le doy. Por ejemplo, como se marca un destino en una navigation region o que metodo usar para una tarea puntual de Godot.

La IA no es el autor principal de las ideas ni de los assets. Las sugerencias se revisan, adaptan y se aplican.
Esto quiere decir que la IA consulta y, despues de que yo analizo que mejoras puedo aplicar, implementa los refactors; no es usada para vibe coding


## Recursos de aprendizaje: ##
* [Principal: UNL](https://www.unl.edu.ar/carreras/tecnicatura-en-diseno-y-programacion-de-videojuegos-2/)
* [Godot Documentation](https://docs.godotengine.org/en/stable/)
* [HUMBLE BUNDLE – GAME DEV 2024 – TIER 3](https://academy.zenva.com/product/humble-bundle-game-dev-2024-tier-3/)
* [Complete Godot 3D](https://www.udemy.com/course/complete-godot-3d/)
* [Godot 4 Shaders](https://www.udemy.com/course/godot-4-shaders/)
* [Godot 4: Build an Action RPG](https://www.udemy.com/course/godot-rpg/)
* [Godot - VFX for Games - Beginner to Intermediate](https://www.udemy.com/course/godot-vfx-for-games/)
* [Godot 4 Best Practices: Practical techniques and strategies for efficient, scalable game development](https://www.packtpub.com/en-us/product/godot-4-best-practices-9781835467824)

## Referencias: ##
* [Battle City NES Gameplay](https://www.youtube.com/watch?v=YqaDd1oAApU)
* [Assault Android Cactus+](https://www.youtube.com/watch?v=1StvcYeEdaU)
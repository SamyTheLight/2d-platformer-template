# Proyecto

Plantilla de plataformas 2D en Godot 4.7 (renderizador GL Compatibility) con GDScript.
Los objetivos de la plantilla están en `README.md`; parte de ellos aún no está implementada.

## Estructura

- `scenes/`: escenas (`main.tscn`, `player.tscn`, `platform.tscn`)
- `scripts/`: scripts GDScript (`player.gd`)

## Controles (mapa de entrada en `project.godot`)

- `move_left`: A
- `move_right`: D
- `jump`: Espacio o W
- `sprint`: Shift

## Convenciones

- Usa sintaxis de Godot 4 (no de Godot 3) y tipado estático.
- Nombres de archivos en snake_case.
- Escribe en inglés los nombres de variables, funciones y demás identificadores, y los comentarios del código.
- Expón con `@export` los valores que se ajustan al probar el juego.
- No edites la carpeta `.godot/` ni los archivos `.uid` e `.import`.
- Si algo es más seguro hacerlo en el editor de Godot (mapa de entrada, ajustes del proyecto, colisiones), explícame los pasos.
- Responde en español.

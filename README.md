# EXA HUB

[![Reviewed on ScriptBlox](https://scriptblox.com/badge/UPDATE-Operation-Z-Day-Keyless-EXA-HUB-Auto-farm-rapid-fire-auto-train-240070)](https://scriptblox.com/script/UPDATE-Operation-Z-Day-Keyless-EXA-HUB-Auto-farm-rapid-fire-auto-train-240070)

![EXA HUB](assets/exa-logo.svg)

Distribución de EXA HUB para Luau.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/kwbw/EXA-HUB/main/loader.lua"))()
```

La distribución usa renombrado de variables locales, formato compacto y una envoltura codificada. La ofuscación es reversible; no es cifrado ni una garantía contra recuperación del código. No incluye claves ni un sistema de licencias.

**Recovery Weapon (optional): Requires the Leech pistol equipped in your secondary slot. Switches below 50% health and returns to your previous weapon at 80%. Cannot be enabled without Leech.**

La recarga tras teletransporte obtiene la distribución de este repositorio. Los perfiles existentes mantienen su espacio local de configuración.

Las licencias de terceros usadas por los componentes incluidos están en `THIRD-PARTY-NOTICES.txt` y se conservan también dentro de la distribución.

## Bee Swarm Simulator (PlaceId 1537690962)

`loader.lua` comprueba `game.PlaceId`: si es `1537690962` descarga y ejecuta `dist/EXA-Kaitun.lua`; en cualquier otro juego carga EXA HUB v64.

## Actualización v64

Se conservan las mejoras de `recovered-63-routefree` y se añaden Magic Bullets y Aim Prediction, desactivados por defecto en perfiles nuevos. Se mantiene la interfaz clásica con tamaño mínimo legible y corrección de los tamaños guardados demasiado estrechos.

Compilación, equivalencia del empaquetado, 26 pruebas sintéticas y arranque en el lobby verificados. El daño real de las nuevas opciones en misión sigue pendiente de validación.

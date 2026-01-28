# 🏔️ Andes 3D: Monte Fitz Roy

Visualización topográfica 3D de alta fidelidad del Monte Fitz Roy, generada programáticamente con R.

![Vista 3D del Fitz Roy](fitz_roy_vscode.png)

## 📝 Descripción
Este proyecto utiliza datos abiertos de elevación (DEM) y técnicas de trazado de rayos (Raytracing) para crear mapas realistas. 

El script descarga automáticamente los datos satelitales de la ubicación especificada, procesa la matriz de elevación y renderiza sombras y texturas basadas en la iluminación solar.

## 🛠️ Tecnologías
* **Lenguaje:** R (4.5.2)
* **Librerías:** `rayshader`, `elevatr`, `raster`, `sf`
* **IDE:** VS Code (Modo Headless/Silencioso para renderizado)

## 🚀 Cómo reproducir este mapa
1. Clona este repositorio.
2. Abre `fitz_roy.R` en RStudio o VS Code.
3. Instala las dependencias (el script lo hace automáticamente con `pacman`).
4. Ejecuta el código para generar una nueva instantánea.

---
*Desarrollado por [Tomas Urquiza](https://github.com/TomasUrquiza)*

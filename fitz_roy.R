# --- SCRIPT MODO SILENCIOSO (PARA VS CODE) ---

# 1. Configuración CRÍTICA: Forzar renderizado sin ventana
# Esto debe ir antes de cargar cualquier librería gráfica
options(rgl.useNULL = TRUE) 

# 2. Cargar librerías
if (!require("pacman")) install.packages("pacman")
pacman::p_load(rayshader, raster, elevatr, sf, viridis, rgl)

# 3. Datos del Fitz Roy
message("Descargando datos...")
loc_df <- data.frame(x = -73.043, y = -49.271) 
crs_prj <- "+proj=longlat +datum=WGS84"
# Bajamos un poco la calidad (z=11) para asegurar que no falle por memoria
elev_data <- get_elev_raster(locations = loc_df, z = 11, prj = crs_prj, clip = "bbox", expand = 0.15)
elmat <- raster_to_matrix(elev_data)

# 4. Renderizar (NO se abrirá ventana, es normal)
message("Generando modelo en memoria (esto tomará unos segundos)...")

# Limpiamos cualquier escena anterior
rgl::clear3d()

elmat %>%
  sphere_shade(texture = "imhof1") %>%
  add_water(detect_water(elmat), color = "imhof1") %>%
  add_shadow(ray_shade(elmat, zscale = 3), 0.5) %>%
  add_shadow(ambient_shade(elmat), 0) %>%
  plot_3d(elmat, 
          zscale = 10,       
          fov = 0,           
          theta = 45,        
          phi = 45,          
          windowsize = c(1000, 800), 
          zoom = 0.6)

# 5. Guardar la foto directamente desde la memoria
message("Guardando imagen 'fitz_roy_vscode.png'...")
render_snapshot("fitz_roy_vscode.png")

message("¡ÉXITO! Revisa tu carpeta, la imagen debería estar ahí.")
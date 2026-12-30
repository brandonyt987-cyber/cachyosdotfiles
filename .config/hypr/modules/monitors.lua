-- Monitor externo AOC Q27G4N a la izquierda (en 0x0)
hl.monitor({
    output = "HDMI-A-1",
    mode = "2560x1440@144", -- Usa 2560x1440@120 o @60 si el cable HDMI limita los Hz
    position = "0x0",
    scale = 1,
})

-- Pantalla del portátil a la derecha (desplazada 2560 píxeles a la derecha)
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "2560x0",
    scale = "auto", -- Mantiene la escala que ya tenías configurada (1.5 / ancho lógico 1280)
})
extends Control
const Flow = preload("res://story_flow.gd")
var flow = Flow.new()
var layout: VBoxContainer

func _ready() -> void:
    render()

func render() -> void:
    if is_instance_valid(layout):
        remove_child(layout)
        layout.queue_free()
    layout = VBoxContainer.new()
    add_child(layout)
    layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    layout.add_theme_constant_override("separation", 5)
    label_text("FREEDOM KNIGHT | Prototipo de flujo (sin combate real)", 23)
    if flow.phase == Flow.Phase.MENU:
        label_text("Modo Historia - Capítulo 1", 36)
        make_button("Iniciar modo historia", flow.start)
        return
    if flow.phase == Flow.Phase.COMING_SOON:
        preview("FinDeLasEtapas.jpeg", "¡Más etapas próximamente!")
        make_button("Volver al menú", flow.exit_to_menu)
        return
    var info: Dictionary = flow.stage()
    label_text("Etapa %s · %s" % [info["id"], info["title"]], 24)
    var bar = HBoxContainer.new()
    layout.add_child(bar)
    make_button("Reanudar" if flow.paused else "Pausar", flow.toggle_pause, bar)
    make_button("Salir al menú", flow.exit_to_menu, bar)
    if flow.paused:
        label_text("PAUSA", 38)
        return
    var prefix = "Etapa%dDelModoHistoria_" % (flow.stage_index + 1)
    match flow.phase:
        Flow.Phase.NARRATIVE:
            preview(prefix + "Parrafo.jpeg", str(info["narrative"]))
            make_button("Continuar", flow.begin_stage)
        Flow.Phase.PLAY:
            preview(prefix + "Juego.jpeg", "Simulación de objetivos — sin personajes controlables.")
            label_text("%s (%d/%d) | %s: %s" % [info["combat"], flow.defeated, info["target"], info["destination"], "Sí" if flow.destination_reached else "No"], 18)
            var controls = HBoxContainer.new()
            layout.add_child(controls)
            var hit = make_button("Simular derrota de enemigo", flow.record_enemy_defeat, controls)
            hit.disabled = flow.defeated >= int(info["target"])
            var goal = make_button("Simular llegada al destino", flow.record_destination, controls)
            goal.disabled = flow.destination_reached
            var finish = make_button("Evaluar etapa (%d/2 objetivos)" % flow.completed_objectives(), flow.finish_stage)
            finish.disabled = not flow.can_finish()
        Flow.Phase.RESULTS:
            preview(prefix + "FinDeLaEtapa.jpeg", "¡Etapa completada!")
            label_text("Resultado simulado: %d/3 estrellas | %d/2 objetivos" % [flow.stars, flow.completed_objectives()], 18)
            label_text("Recompensa de diseño máxima: %d monedas y %d gemas (sin inventario conectado)." % [info["coins"], info["gems"]], 18)
            var actions = HBoxContainer.new()
            layout.add_child(actions)
            make_button("Reintentar", flow.retry, actions)
            make_button("Siguiente etapa", flow.next_stage, actions)

func label_text(value: String, size: int) -> void:
    var label = Label.new()
    label.text = value
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.add_theme_font_size_override("font_size", size)
    layout.add_child(label)

func preview(filename: String, fallback: String) -> void:
    var path = "res://assets/" + filename
    if not ResourceLoader.exists(path):
        label_text(fallback, 24)
        return
    var view = TextureRect.new()
    view.texture = load(path) as Texture2D
    view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    view.size_flags_vertical = Control.SIZE_EXPAND_FILL
    view.custom_minimum_size = Vector2(0, 180)
    layout.add_child(view)

func make_button(value: String, action: Callable, parent: Container = null) -> Button:
    var button = Button.new()
    button.text = value
    button.custom_minimum_size = Vector2(0, 44)
    button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button.pressed.connect(perform.bind(action))
    if parent == null:
        layout.add_child(button)
    else:
        parent.add_child(button)
    return button

func perform(action: Callable) -> void:
    action.call()
    render()

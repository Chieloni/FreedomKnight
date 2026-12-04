extends RefCounted
## Independent story progression model; connect real gameplay signals in a later integration.
const STAGES = [
    {
        "id": "1-1",
        "title": "Reconocimiento",
        "target": 3,
        "combat": "Derrota a todos los guardias",
        "destination": "Avanza hacia el campamento",
        "coins": 50,
        "gems": 1,
        "narrative": "El Inicio del Conflicto: the Kingdom of Harmony has lived in peace through music, but a mysterious dissonance threatens its balance. The knight and allies must discover its origin."
    },
    {
        "id": "1-2",
        "title": "Camino al Campamento",
        "target": 5,
        "combat": "Derrota a todos los enemigos",
        "destination": "Llega al campamento",
        "coins": 75,
        "gems": 2,
        "narrative": "After repelling the first attack, the knight follows the intruders' trail to a forest camp to discover information about the dissonance."
    },
    {
        "id": "1-3",
        "title": "El Centro del Campamento",
        "target": 1,
        "combat": "Derrota al comandante",
        "destination": "Libera el camino hacia la salida",
        "coins": 100,
        "gems": 3,
        "narrative": "The knight reaches the enemy camp, where a commander coordinates the troops. The knight must confront them and discover their plans."
    },
    {
        "id": "1-4",
        "title": "La Ruta de Escape",
        "target": 7,
        "combat": "Derrota a todos los enemigos",
        "destination": "Llega al punto de huida",
        "coins": 150,
        "gems": 5,
        "narrative": "After the commander falls, the knight uses the confusion to escape with the information discovered, while enemies regroup to stop the escape."
    }
]
enum Phase { MENU, NARRATIVE, PLAY, RESULTS, COMING_SOON }
var phase: Phase = Phase.MENU
var stage_index: int = 0
var defeated: int = 0
var destination_reached: bool = false
var paused: bool = false
var stars: int = 0

func stage() -> Dictionary:
    return STAGES[stage_index]

func start() -> void:
    stage_index = 0
    reset_stage()
    phase = Phase.NARRATIVE

func reset_stage() -> void:
    defeated = 0
    destination_reached = false
    paused = false
    stars = 0

func begin_stage() -> void:
    if phase == Phase.NARRATIVE and not paused:
        phase = Phase.PLAY

# Count valid defeated targets only; in stage 1-3 count the commander.
func record_enemy_defeat() -> void:
    if phase == Phase.PLAY and not paused:
        defeated = mini(defeated + 1, int(stage()["target"]))

func record_destination() -> void:
    if phase == Phase.PLAY and not paused:
        destination_reached = true

func completed_objectives() -> int:
    return int(defeated >= int(stage()["target"])) + int(destination_reached)

func can_finish() -> bool:
    return phase == Phase.PLAY and not paused and completed_objectives() >= 1

func finish_stage() -> void:
    if not can_finish():
        return
    stars = 3 if completed_objectives() == 2 else 1
    if stars == 1 and defeated > 0 and defeated < int(stage()["target"]):
        stars = 2
    phase = Phase.RESULTS

func next_stage() -> void:
    if phase != Phase.RESULTS or paused:
        return
    if stage_index == STAGES.size() - 1:
        phase = Phase.COMING_SOON
    else:
        stage_index += 1
        reset_stage()
        phase = Phase.NARRATIVE

func retry() -> void:
    if phase == Phase.RESULTS and not paused:
        reset_stage()
        phase = Phase.PLAY

func exit_to_menu() -> void:
    reset_stage()
    phase = Phase.MENU

func toggle_pause() -> void:
    if phase in [Phase.NARRATIVE, Phase.PLAY, Phase.RESULTS]:
        paused = not paused

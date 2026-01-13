extends Stage

@onready var diag = load("res://scenes/game/huds/dialogue.tscn")

func _init() -> void :

    Conductor.beat_hit.connect(_on_beat_hit)
    Conductor.step_hit.connect(_on_step_hit)
    Conductor.measure_hit.connect(_on_measure_hit)

    if Game.mode != Game.PlayMode.FREEPLAY:
        Conductor.in_cutscene = true
    else:
        Conductor.in_cutscene = false

func _ready() -> void :
    if Game.mode != Game.PlayMode.FREEPLAY:
        instanceDialogue()

func _on_beat_hit(beat: int) -> void :
    pass

func _on_step_hit(step: int) -> void :
    pass


func _on_measure_hit(measure: int) -> void :
    pass

func instanceDialogue():
    var id = diag.instantiate()
    id.dialogPath = "res://resources/dialogues/diag2.json"
    get_tree().current_scene.add_child(id)

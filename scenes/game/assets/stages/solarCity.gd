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
        if (Game.instance.metadata.display_name == "Wavy City"):
            instanceDialogue("res://resources/dialogues/diag4.json")
        else:
            instanceDialogue("res://resources/dialogues/diag5.json")

func _on_beat_hit(beat: int) -> void :
    if (beat % 2 == 0):
        $KaruNpc.play(Game.instance.metadata.display_name)

func _on_step_hit(step: int) -> void :
    pass

func _on_measure_hit(measure: int) -> void :
    pass

func instanceDialogue(path):
    var id = diag.instantiate()
    id.dialogPath = path
    get_tree().current_scene.add_child(id)

extends Stage

@onready var diag = load("res://scenes/game/huds/dialogue.tscn")
@onready var cutsceneEnd = load("res://scenes/game/cutscenes/laneStoryEnd.tscn")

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
        print(Game.instance.metadata.display_name)
        if (Game.instance.metadata.display_name == "Getting Wasted"):
            instanceDialogue("res://resources/dialogues/diag1_song3.json")
        if (Game.instance.metadata.display_name == "Phantom Funk"):
            instanceDialogue("res://resources/dialogues/diag1_song2.json")
        if (Game.instance.metadata.display_name == "Fresh Lane Mix"):
            $bf.show()
            instanceDialogue("res://resources/dialogues/diag1_song4.json")
    else:
        if (Game.instance.metadata.display_name == "Fresh Lane Mix"):
            $bf.show()


func _on_beat_hit(beat: int) -> void :
    if Game.mode == Game.PlayMode.FREEPLAY:
        return
    if (beat == 164 and Game.instance.metadata.display_name == "Fresh Lane Mix"):
        Conductor.in_cutscene = true
        var id = cutsceneEnd.instantiate()
        get_tree().current_scene.add_child(id)

func _on_step_hit(step: int) -> void :
    pass


func _on_measure_hit(measure: int) -> void :
    pass

func instanceDialogue(path):
    var id = diag.instantiate()
    id.dialogPath = path
    get_tree().current_scene.add_child(id)

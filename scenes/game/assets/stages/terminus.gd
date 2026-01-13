extends Stage

@export var speed: float = 1.0
@export var direction: Vector2 = Vector2(1, 1)

@onready var diag = load("res://scenes/game/huds/dialogue.tscn")

var offset: = Vector2.ZERO

func _process(delta):
    offset += direction * speed * delta
    $backdrop / color_rect.material.set_shader_parameter("offset", offset)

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
        instanceDialogue("res://resources/dialogues/diag3.json", false, false)

func _on_beat_hit(beat: int) -> void :
    if (beat == 64):
        $backdrop / animation_player.play("cloudsAppear")
    if (beat == 128):
        $backdrop / animation_player.play("speedup")
    if (beat == 160):
        $backdrop / animation_player.play("cloudsDisappear")
    if (beat == 216):
        $backdrop / animation_player.play("planetCollide")
    if (beat == 224):
        $backdrop / animation_player.play("Speedlines2")
    if (beat == 256):
        $backdrop / animation_player.play("Speedlines2Disappear")
    if (beat == 304):
        $backdrop / animation_player.play_backwards("SpeedlinesAppear2")
    if (beat == 320):
        $backdrop / animation_player.play("Speedlines2Disappear2")
    if (beat == 425 and Game.mode != Game.PlayMode.FREEPLAY):
        Conductor.in_cutscene = true
        instanceDialogue("res://resources/dialogues/diagspameLast.json", true, false)

func _on_step_hit(step: int) -> void :
    pass

func _on_measure_hit(measure: int) -> void :
    pass

func instanceDialogue(path, returnsToMenu, goesToNextSong):
    var id = diag.instantiate()
    id.dialogPath = path
    if (returnsToMenu):
        id.returnsToMenu = true
    get_tree().current_scene.add_child(id)

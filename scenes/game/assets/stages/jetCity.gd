extends Stage

@onready var diag = load("res://scenes/game/huds/dialogue.tscn")
var nixWalk = false
var policeFollows = false

func _init() -> void :
    Game.instance.event_hit.connect(_on_event_hit)
    Conductor.beat_hit.connect(_on_beat_hit)
    Conductor.step_hit.connect(_on_step_hit)
    Conductor.measure_hit.connect(_on_measure_hit)

    if Game.mode != Game.PlayMode.FREEPLAY:
        Conductor.in_cutscene = true
    else:
        Conductor.in_cutscene = false

func _ready() -> void :
    if Game.mode != Game.PlayMode.FREEPLAY:
        instanceDialogue("res://resources/dialogues/diag1.json", false, false)
    if !(Game.instance.metadata.display_name == "Byproduct" or Game.instance.metadata.display_name == "Beyond the Stars Remix"):
        return
    $canvas_layer / song_author_card / SongName.text = "[center]" + Game.instance.metadata.display_name
    if (Game.instance.metadata.display_name != "Byproduct"):
        $canvas_layer / song_author_card / Author.text = "[center]BoxOfGolds[/center]"

func _process(delta: float) -> void :
    if (nixWalk):
        $nix.position.x += (3.8 * 60) * delta
    if (policeFollows):
        $PoliceCar.position.x += (4.8 * 60) * delta

func _on_beat_hit(beat: int) -> void :
    if (Game.instance.metadata.display_name == "Target Practice"):
        if (beat == 128):
            nixWalk = true
        if (beat == 132):
            policeFollows = true

    if (beat == 318 and Game.mode != Game.PlayMode.FREEPLAY):
        Conductor.in_cutscene = true
        instanceDialogue("res://resources/dialogues/diag1_song1.json", false, true)

    if (beat == 320 and !(Game.instance.metadata.display_name == "Target Practice" or Game.instance.metadata.display_name == "Beyond the Stars")):
        $color_rect.show()
        Game.instance._characters.hide()

func _on_step_hit(step: int) -> void :
    pass


func _on_measure_hit(measure: int) -> void :
    pass

func _on_event_hit(event: EventData) -> void :

    if event.name.to_lower() != &"zoomcamera":
        return


    var camera = Game.instance.camera



    var steps = Conductor.beat_delta / 2.5 * float(event.data[0]["duration"])
    if (event.data[0]["ease"] == "elasticInOut"):
        create_tween().set_trans(Tween.TRANS_ELASTIC).tween_property(
            camera, "zoom", Vector2(event.data[0]["zoom"], event.data[0]["zoom"]), steps).set_ease(Tween.EASE_IN_OUT)

func instanceDialogue(path, returnsToMenu, goesToNextSong):
    var id = diag.instantiate()
    id.dialogPath = path
    if (returnsToMenu):
        id.returnsToMenu = true
    if (goesToNextSong):
        id.goesToNextSong = true
    get_tree().current_scene.add_child(id)

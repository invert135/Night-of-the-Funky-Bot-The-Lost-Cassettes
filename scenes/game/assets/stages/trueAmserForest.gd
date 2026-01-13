extends Stage

func _init() -> void :
    Game.instance.event_hit.connect(_on_event_hit)
    Conductor.beat_hit.connect(_on_beat_hit)
    Conductor.step_hit.connect(_on_step_hit)
    Conductor.measure_hit.connect(_on_measure_hit)

func _on_beat_hit(beat: int) -> void :
    pass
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

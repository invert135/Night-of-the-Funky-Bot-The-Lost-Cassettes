extends Stage

func _init() -> void :
    Game.instance.hud.health_bar.hideIcons()
    Conductor.beat_hit.connect(_on_beat_hit)
    Conductor.step_hit.connect(_on_step_hit)
    Conductor.measure_hit.connect(_on_measure_hit)

func _on_beat_hit(beat: int) -> void :
    if (beat == 23):
        $animation_player.play("opener")
    if (beat == 32):
        Game.instance.hud.health_bar.showIcons()
        $animation_player.play("opener_2")

func _on_step_hit(step: int) -> void :
    pass


func _on_measure_hit(measure: int) -> void :
    pass

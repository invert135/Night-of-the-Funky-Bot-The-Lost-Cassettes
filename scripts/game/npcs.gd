extends AnimatedSprite2D

@export var bopsToTheBeat: bool = true

func _ready() -> void :
    Conductor.beat_hit.connect(_on_beat_hit)
    if (animation == "nEight"):
        play()

func _on_beat_hit(beat: int) -> void :
    if (beat % 2 == 0 and bopsToTheBeat):
        $animation_player.play("bop")

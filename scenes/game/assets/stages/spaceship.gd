extends Stage

@export var amplitude: float = 2.0
@export var speed: float = 1.0

var time_passed: float = 0.0
var wave_offset: float = 0.0

func _process(delta: float) -> void :
    time_passed += delta * speed
    wave_offset = sin(time_passed) * amplitude
    Game.instance.camera.offset.y = wave_offset

func _init() -> void :

    Conductor.beat_hit.connect(_on_beat_hit)
    Conductor.step_hit.connect(_on_step_hit)
    Conductor.measure_hit.connect(_on_measure_hit)

func _on_beat_hit(beat: int) -> void :
    if (beat % 2 != 0):
        return
    $maya.frame = 0
    $maya.play("default")

func _on_step_hit(step: int) -> void :
    pass

func _on_measure_hit(measure: int) -> void :
    pass

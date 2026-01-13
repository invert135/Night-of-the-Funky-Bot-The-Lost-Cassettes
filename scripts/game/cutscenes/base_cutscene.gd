






class_name BaseCutscene extends FunkinScript





@export var play_in_freeplay: bool = false


func _ready() -> void :
    super ()
    if Game.mode == Game.PlayMode.FREEPLAY and not play_in_freeplay:
        queue_free()
        return

    game.hud.pause_countdown = true




func finish() -> void :
    game.hud.pause_countdown = false
    queue_free()

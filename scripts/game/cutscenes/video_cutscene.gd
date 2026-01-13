

class_name VideoCutscene extends BaseCutscene




@export var hide_game: bool = true



@export var allow_skipping: bool = true

@onready var _video_player: VideoStreamPlayer = %player


func _ready() -> void :
    super ()

    _video_player.play()

    if hide_game:
        game.visible = false
        game.hud.visible = false


func _input(event: InputEvent) -> void :
    if not allow_skipping:
        return
    if event.is_echo():
        return
    if not event.is_pressed():
        return
    if event.is_action("ui_accept"):
        finish()




func finish() -> void :
    super ()

    if hide_game:
        game.visible = true
        game.hud.visible = true

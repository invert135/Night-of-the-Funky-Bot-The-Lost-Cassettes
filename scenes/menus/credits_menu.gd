class_name CreditsMenu extends Node2D


const default_target_scene: String = "scenes/menus/main_menu.tscn"
static  var target_scene: String = default_target_scene

@onready var interface: Control = %interface
@onready var section: Node2D = %section
@onready var section_label: Alphabet = %section_label
var section_tween: Tween

var selected: int = 0
var active: bool = true


func _ready() -> void :
    var music_player: = GlobalAudio.music
    Conductor.tempo = 125.0
    music_player.stream = load("res://resources/music/menus/freeplayRandom.ogg")
    music_player.play()
    Conductor.reset()

func _input(event: InputEvent) -> void :
    if not active:
        return
    if event.is_echo():
        return
    if not event.is_pressed():
        return
    if event.is_action(&"ui_cancel"):
        active = false
        GlobalAudio.get_player("MENU/CANCEL").play()
        Conductor.tempo = 98.0
        SceneManager.switch_to(target_scene)
        target_scene = default_target_scene

func _exit_tree() -> void :
    GlobalAudio.music.stream = load("res://resources/music/menus/funkyMenu.ogg")

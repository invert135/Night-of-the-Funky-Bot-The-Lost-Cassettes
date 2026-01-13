class_name CheckboxOption extends Option


@onready var alphabet: Alphabet = $alphabet
@onready var checkbox: AnimatedSprite = $checkbox

@export var section: StringName = &"gameplay"
@export var key: StringName = &"centered_receptors"






@export var strings: Array[String] = []

var toggled: bool:
    set(value):
        Config.set_value(section, key, value if strings.size() < 2 else strings[int(value)])
    get:
        if strings.size() > 1:
            return Config.get_value(section, key) == strings[1]

        return Config.get_value(section, key)


func _ready() -> void :






    update_animation()


func _select() -> void :
    toggled = not toggled
    GlobalAudio.get_player(^"MENU/CONFIRM").play()
    update_animation()


func update_animation() -> void :
    if toggled:
        checkbox.play(&"selecting")

    else:
        checkbox.play(&"unselected")



func _on_checkbox_animation_finished() -> void :
    if checkbox.animation == &"selecting":
        checkbox.play(&"selected")

extends CanvasLayer

@export var dialogPath = ""
@export var textSpeed = 0.025

var dialog
var phraseNum = 0
var finished = false
var returnsToMenu = false
var goesToNextSong = false

@onready var nextDiagSpr = $dialogueBox / NextDiag
@onready var charaText = $dialogueBox / rich_text_label
@onready var timer = $timer
@onready var portrait = $dialogueBox / Portrait
@onready var animPlayer = $animation_player
@onready var dialogueDone = false
@onready var deletionTimer = 0.2

func _process(delta):
    if (Input.is_action_just_pressed("ui_accept")):
        if finished and !dialogueDone:
            nextPhrase()
            $Confirm.play()
        else:
            charaText.visible_characters = len(charaText.text)
    if (dialogueDone):
        deletionTimer -= delta








func getDialog():
    var file = FileAccess.open(dialogPath, FileAccess.READ)
    var parsedResult = JSON.parse_string(file.get_as_text())

    if (parsedResult is Array):
        return parsedResult
    else:
        print("hijo de su perra mdre algo falló aaaaaaaaa")
        return {}

func nextPhrase() -> void :
    if phraseNum >= len(dialog):
        if ( !dialogueDone):
            nextDiagSpr.visible = false
            animPlayer.speed_scale *= 2
            dialogueDone = true
            animPlayer.play("Out")
        return
    nextDiagSpr.visible = false
    finished = false
    charaText.text = dialog[phraseNum]["Text"]
    charaText.visible_characters = 0
    var img = "res://resources/2dSprites/dialogueAssets/spr_" + dialog[phraseNum]["Name"] + ".png"

    portrait.texture = load(img)

    while charaText.visible_characters < len(charaText.text):
        charaText.visible_characters += 1
        $txtSound.play()
        $txtSound.pitch_scale = 1 + randf_range(-0.1, 0.1)
        timer.start()
        await timer.timeout

    finished = true
    phraseNum += 1
    nextDiagSpr.visible = true
    return

func resetFunc():
    $CanvasLayer.visible = false

func _on_animation_player_animation_finished(anim_name: StringName) -> void :
    if (anim_name == "Out"):
        if (goesToNextSong):
            get_tree().reload_current_scene()
        if (returnsToMenu):
            SceneManager.switch_to("scenes/menus/story_mode_menu.tscn")
        Conductor.in_cutscene = false
        queue_free()

func _on_intro_timer_timeout() -> void :
    timer.wait_time = textSpeed
    dialog = getDialog()

    nextPhrase()
    $animation_player.play("EnterSandman")

extends CanvasLayer


func _on_animation_player_animation_finished(anim_name: StringName) -> void :
    if (anim_name == "animationStart"):
        SceneManager.switch_to("scenes/menus/story_mode_menu.tscn")
        Conductor.in_cutscene = false

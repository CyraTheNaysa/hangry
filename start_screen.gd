extends Control

	

func _on_play_button_pressed():
	get_tree().set_meta("difficulty", $DifficultyButton.selected)
	get_tree().change_scene_to_file("res://Main.tscn")

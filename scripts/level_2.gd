extends Button
class_name buttonTwo

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")

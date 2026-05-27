extends Node2D



func _on_portal_area_entered(area: Area2D) -> void:
	print("level complete")
	get_tree().change_scene_to_file("res://prefabs/level_complete.tscn")

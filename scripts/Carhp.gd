extends Label

func _on_player_2_hit(hp : int) -> void:
	text = "Car Integrity: " + str(hp)

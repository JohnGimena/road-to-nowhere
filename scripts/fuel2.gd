extends Label

func _on_player_2_moved(food : int) -> void:
	text = "Food Supply: " + str(food * 0.1)

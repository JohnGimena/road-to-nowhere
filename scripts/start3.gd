extends Control

@onready var label = $Timer

func _on_player_2_started(timeleft : int) -> void:
	label.text = str(timeleft)
	
	if timeleft == 0:
		label.text = ""

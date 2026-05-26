extends Node2D
class_name levelOne

@onready var level2 = levelTwo
@onready var portal = $Portal
var complete = false


func _on_portal_area_entered(area: Area2D) -> void:
	complete = true
	print("level complete")

extends Area2D
class_name Slow

var direction = randf_range(0,1)
@onready var sprite = $Sprite2D

func _ready() -> void:
	if direction == 1:
		pass
	else:
		sprite.flip_h

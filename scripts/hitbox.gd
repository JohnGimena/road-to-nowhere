extends Area2D

@onready var particle = $slowed
@onready var delay = $delayTimer

func  _ready() -> void:
	particle.visible = true
	particle.emitting = true
	delay.start()

func _on_area_entered(area: Area2D) -> void:
	if area is Slow:
		particle.visible = true
		particle.emitting = true


func _on_area_exited(area: Area2D) -> void:
	if area is Slow:
		particle.emitting = false


func _on_delay_timer_timeout() -> void:
	particle.emitting = false

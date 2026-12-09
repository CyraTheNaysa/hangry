extends Area2D

@export var is_food = true
@export var fall_speed = 200.0

func _process(delta):
	position.y += fall_speed * delta
	if position.y > 950:
		queue_free()

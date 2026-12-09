extends Area2D

@export var is_food = true
@export var fall_speed = 200.0
@onready var sprite = $Sprite2D
var food_sprites = [
	preload("res://food/apple.png"),
	preload("res://food/bread.png")
]
var notfood_sprites = [
	preload("res://notfood/fishbone.png"),
	preload("res://notfood/paper.png")
]

func _ready():
	if is_food:
		sprite.texture = food_sprites.pick_random()
	else:
		sprite.texture = notfood_sprites.pick_random()

func _process(delta):
	position.y += fall_speed * delta
	if position.y > 950:
		queue_free()

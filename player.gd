extends CharacterBody2D
@export var speed:float = 300.0
@onready var animation = $Playeranimation
@onready var idletimer = $IdleTimer
func _physics_process(delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	if direction.x != 0:
		animation.flip_h = direction.x < 0
	velocity = direction * speed
	move_and_slide()
	position.x = clamp(position.x, 150,930)
	position.y = clamp(position.y, 430,490)
	
func _ready():
	animation.stop()
	animation.frame = 0
	idletimer.start()
	animation.animation_finished.connect(_on_animation_finished)
	idletimer.timeout.connect(_on_idle_timer_timeout)
	$PlateArea.area_entered.connect(_on_plate_area_entered)
func _on_plate_area_entered(area):
	if area.get("is_food") != null:
			print("caught!")
			get_tree().current_scene.call(
				"on_item_caught",
				area.get("is_food")
			)
			area.queue_free()
			
func _on_animation_finished():
	animation.stop()
	animation.frame = 0
	idletimer.start()
func _on_idle_timer_timeout():
	animation.play("idle")

				

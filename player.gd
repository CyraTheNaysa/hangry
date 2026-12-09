extends CharacterBody2D
@export var speed = 300.0

func _physics_process(delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	velocity = direction * speed
	move_and_slide()
	position.x = clamp(position.x, 40,920)
	position.y = clamp(position.y, 640,780)
	
func _ready():
	$PlateArea.area_entered.connect(_on_plate_area_entered)
		
func _on_plate_area_entered(area):
	if area.has_method("is_food"):
			get_tree().current_scene.on_item_caught(area.is_food)
			area.queue_free()
				

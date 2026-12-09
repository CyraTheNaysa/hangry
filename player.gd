extends CharacterBody2D
@export var speed:float = 300.0

func _physics_process(delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	velocity = direction * speed
	move_and_slide()
	position.x = clamp(position.x, 150,930)
	position.y = clamp(position.y, 430,490)
	
func _ready():
	$PlateArea.area_entered.connect(_on_plate_area_entered)
func _on_plate_area_entered(area):
	if area.get("is_food") != null:
			print("caught!")
			get_tree().current_scene.call(
				"on_item_caught",
				area.get("is_food")
			)
			area.queue_free()

				

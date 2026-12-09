extends Node2D
const FOOD = preload("res://food.tscn")
const BAD_ITEM = preload("res://baditem.tscn")
var anger = 50
var game_over = false
@onready var anger_bar = $UI/Control/angerbar
@onready var status_label = $UI/Control/StatusLabel
@onready var spawner = $SpawnerTimer

func _ready():
	anger_bar.max_value = 100
	anger_bar.value = anger
	spawner.timeout.connect(spawn_item)
	
func spawn_item():
	if game_over:
		return
	var item
	if randf() < 0.7:
		item = FOOD.instantiate()
	else:
		item = BAD_ITEM.instantiate()
	item.position = Vector2(
		randf_range(40,920),
		-40
	)
	add_child(item)
	
func on_item_caught(is_food):
	if game_over:
		return
	if is_food:
		anger -= 10
		print("omg good food")
	else:
		anger += 15
		print("EWWWW")
		
		anger = clamp(anger,0,100)
		anger_bar.valie = anger
		check_game_state()
		
func check_game_state():
	if anger <= 0:
		game_over = true
		status_label.text = "huuraaah"
			
		spawner.stop()
		$Player.set_physics_process(false)
		
	elif anger >= 100:
		game_over = true
		status_label.text = "booo game over"
			
		spawner.stop()
		$Player.set_physics_process(false)

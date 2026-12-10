extends Node2D
const FOOD = preload("res://food.tscn")
const BAD_ITEM = preload("res://baditem.tscn")
var anger = 50
var game_over = false
var best_time = 0
var selected_difficulty = 1
var base_chance = 0.7
var speed = 30.0
@onready var animation = $Player/Playeranimation
@onready var anger_bar = $UI/Control/angerbar
@onready var status_label = $UI/Control/StatusLabel
@onready var spawner = $SpawnerTimer
@onready var giant = $Giant
var is_paused = false
var difficulty_timer = 0.0
var difficulty_interval = 10.0
var difficulty_level = 1
var survival_time = 0.0
var expressions = [
	preload("res://happy.png"),
	preload("res://neutralgood.png"),
	preload("res://neutral.png"),
	preload("res://neutralbad.png"),
	preload("res://mad.png"),
	preload("res://pissed.png")
]

func update_giant():
	if anger <= 20:
		giant.texture = expressions[0]
	elif anger <= 40:
		giant.texture = expressions[1]
	elif anger <= 60:
		giant.texture = expressions[2]
	elif anger <= 80:
		giant.texture = expressions[3]
	elif anger <= 90:
		giant.texture = expressions[4]
	else:
		giant.texture = expressions[5]	
	
func _ready():
	animation.play("idle")
	get_tree().paused = false
	is_paused = false
	$UI/Control/angerbar.max_value = 100
	$UI/Control/angerbar.value = anger
	anger_bar.max_value = 100
	anger_bar.value = anger
	spawner.timeout.connect(spawn_item)
	update_giant()
	$CanvasLayer/EndScreen.hide()

	selected_difficulty = get_tree().get_meta("difficulty",1)
	spawner.stop()
	apply_difficulty()
	spawner.start()
func spawn_item():
	if game_over:
		return
	var item
	var food_chance = max (
		0.3,
		base_chance - (difficulty_level -1 )*0.1
	)
	if randf() < food_chance:
		item = FOOD.instantiate()
	else:
		item = BAD_ITEM.instantiate()
	item.position = Vector2(
		randf_range(40,920),
		-40
	)
	add_child(item)
	item.fall_speed += (difficulty_level - 1) * speed
func on_item_caught(is_food):
	if game_over:
		return
	if is_food:
		anger -= 5
		print("omg good food")
	else:
		anger += 10
		print("EWWWW")
		
	anger = clamp(anger,0,100)
	$UI/Control/angerbar.value = anger
	update_giant()
	check_game_state()
func check_game_state():
	if anger <= 0:
		show_end_screen(true)
		
	elif anger >= 100:
		show_end_screen(false)

func _process(delta):
	if game_over:
		return
	survival_time += delta
	difficulty_timer += delta
	if difficulty_timer >= difficulty_interval:
		difficulty_timer = 0
		difficulty_level += 1
		print("Difficulty level: ", difficulty_level)
		increase_difficulty()
		$UI/LevelLabel.text = "Level : " + str(difficulty_level)
		show_warning()
func increase_difficulty():
	spawner.wait_time = max(0.4, spawner.wait_time - 0.15)
func show_end_screen(won):
	print("showing end screen")
	game_over = true
	spawner.stop()
	var screen = $CanvasLayer/EndScreen
	screen.visible = true
	print("gameover")
	print("show?: ", screen.visible)
	
	if won:
		$CanvasLayer/EndScreen/ResultLabel.text = "win yay"
		$CanvasLayer/EndScreen/ScoreLabel.text = "Survived: " + str(roundi(survival_time)) + " seconds"
		$CanvasLayer/EndScreen/BestTimeLabel.text = "Best Time: " + str(best_time) + " seconds"

	else:
		$CanvasLayer/EndScreen/ResultLabel.text = "game over :c"
		
		$CanvasLayer/EndScreen/ScoreLabel.text = "Survived: " + str(roundi(survival_time)) + " seconds"
		best_time = max(best_time, roundi(survival_time))
		$CanvasLayer/EndScreen/BestTimeLabel.text = "Best Time: " + str(best_time) + " seconds"
func _on_restart_button_pressed():
	get_tree().reload_current_scene()


func _on_pause_button_pressed():
	is_paused = !is_paused
	get_tree().paused = is_paused
	if is_paused:
		$UI/PauseButton.text = "RESUME"
	else:
		$UI/PauseButton.text = "PAUSE"

func show_warning():
	var message = ""
	if difficulty_level == 2:
		message = "uh oh it's getting harder"
	elif difficulty_level == 3:
		message = "Watch out gng"
	elif difficulty_level == 4:
		message = "becareful!!"
	elif difficulty_level == 5:
		message = "you can do it!!"
	elif difficulty_level == 6:
		message = "keep going"
	elif difficulty_level == 7:
		message = "WOAH!"
	elif difficulty_level == 8:
		message = "DAMNNN ITS GETTING HARDER"
	elif difficulty_level == 9:
		message = "uh oh"
	elif difficulty_level >= 10:
		message = "how are you still alive"
	else:
		message = "the giant is furious"
func _on_warning_timer_timeout():
	$CanvasLayer/WarningLabel.hide()


func _on_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://start_screen.tscn")

func apply_difficulty():
	match selected_difficulty:
		0:
			spawner.wait_time = 1.8
			base_chance = 0.8
			speed = 20.0
		1:
			spawner.wait_time = 1.5
			base_chance = 0.7
			speed = 30.0
		2:
			spawner.wait_time = 0.7
			base_chance = 0.45
			speed = 60.0
			

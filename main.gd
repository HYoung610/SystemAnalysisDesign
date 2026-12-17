extends Node2D

var score = 0

@onready var score_label = $HUD/ScoreLabel
@onready var levels = $Levels
@onready var music = $InGameMusic
@onready var coin_sound = $CoinSound

func _ready():

	# Initialize score
	score = 0
	score_label.text = "Score: " + str(score)

	# Get selected theme from Main Menu
	var selected_theme = get_tree().root.get_meta("selected_theme", "desert")

	print("SELECTED THEME: ", selected_theme)

	# Load selected level
	match selected_theme:

		"desert":
			print("Loading Desert Level")
			load_level("res://desert_level.tscn")

		"snow":
			print("Loading Snow Level")
			load_level("res://snow_level.tscn")
		"lava":
			print("Loading Lava Level")
			load_level("res://lava_level.tscn")
		_:
			push_error("Unknown theme: " + str(selected_theme))

	# Connect player game over
	if not $Player.game_over.is_connected(_on_player_game_over):
		$Player.game_over.connect(_on_player_game_over)
	# Start background music
	# Start background music
# Start background music

	# Start background music
	if music.stream:
		music.play()
		print("Background music started!")
	else:
		print("ERROR: Background music is missing!")



func load_level(path):

	# Check if scene exists
	if not ResourceLoader.exists(path):
		push_error("Scene does not exist: " + path)
		return

	var level_scene = load(path)

	if level_scene == null:
		push_error("Could not load level: " + path)
		return

	# Remove previous level
	for child in levels.get_children():
		levels.remove_child(child)
		child.queue_free()

	# Load new level
	var level_instance = level_scene.instantiate()
	levels.add_child(level_instance)

	print("ACTUAL LEVEL LOADED: ", level_instance.scene_file_path)

	# Set player starting position
	var spawn = level_instance.get_node_or_null("PlayerSpawn")

	if spawn:
		$Player.global_position = spawn.global_position
	else:
		push_warning("PlayerSpawn not found!")

	# Connect coins
	var coins = get_tree().get_nodes_in_group("coins")

	print("COINS FOUND: ", coins.size())

	for coin in coins:
		if coin.has_signal("coin_collected"):
			if not coin.coin_collected.is_connected(_on_coin_collected):
				coin.coin_collected.connect(_on_coin_collected)
				

	# Connect finish flag
	for flag in get_tree().get_nodes_in_group("finish_flag"):
		if flag.has_signal("body_entered"):
			if not flag.body_entered.is_connected(_on_finish_flag_body_entered):
				flag.body_entered.connect(_on_finish_flag_body_entered)


func _on_coin_collected():
	score += 1

	print("COIN COLLECTED!")
	print("CURRENT SCORE: ", score)

	score_label.text = "Score: " + str(score)

	if coin_sound and coin_sound.stream:
		
		coin_sound.play()
		print("Coin sound playing: ", coin_sound.playing)
	else:
		print("ERROR: CoinSound missing or no audio assigned!")

	
func _on_player_game_over():

	var game_over_screen = $HUD/GameOver

	game_over_screen.show()
	game_over_screen.move_to_front()

	$HUD/GameOver/CenterContainer/VBoxContainer/CoinsCollected.text = "Coins Collected: " + str(score)


func _on_restart_pressed() -> void:

	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:

	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_finish_flag_body_entered(body: Node2D) -> void:

	if body == $Player:

		$HUD/LevelComplete/CenterContainer/VBoxContainer/Coins.text = "Coins Collected: " + str(score)

		$HUD/LevelComplete.show()

		body.velocity = Vector2.ZERO
		body.set_physics_process(false)

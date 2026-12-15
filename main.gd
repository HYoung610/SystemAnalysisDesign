extends Node2D

var score = 0

@onready var score_label = $HUD/ScoreLabel

func _ready():
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.coin_collected.connect(_on_coin_collected)
	$Player.game_over.connect(_on_player_game_over)
	
func _on_coin_collected():
	score += 1
	score_label.text = "Score: " + str(score)
	$CoinSound.play()

func _on_player_game_over():
	var game_over_screen = $HUD/GameOver
	game_over_screen.show()
	game_over_screen.move_to_front()
	$HUD/GameOver/CenterContainer/VBoxContainer/CoinsCollected.text = "Coins Collected: " + str(score)
	$HUD/GameOver.show()
	

func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_finish_flag_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		$HUD/LevelComplete/CenterContainer/VBoxContainer/Coins.text = "Coins Collected:" + str(score)
	$HUD/LevelComplete.show()
	body.velocity = Vector2.ZERO
	body.set_physics_process(false)


extends Node2D

var score = 0

@onready var score_label = $HUD/ScoreLabel

func _ready():
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.coin_collected.connect(_on_coin_collected)

func _on_coin_collected():
	score += 1
	score_label.text = "Score: " + str(score)
	$CoinSound.play()

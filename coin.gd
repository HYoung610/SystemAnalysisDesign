extends Area2D

signal coin_collected

@onready var coin_sound = $CoinSound

func _ready():
	var coin_shape = Polygon2D.new()
	var points = PackedVector2Array()

	for i in range(32):
		var angle = i * TAU / 32
		points.append(Vector2(cos(angle), sin(angle)) * 14)

	coin_shape.polygon = points
	coin_shape.color = Color.GOLD
	add_child(coin_shape)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D:
		monitoring = false
		coin_collected.emit()
		queue_free()
		

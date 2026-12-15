extends CharacterBody2D
@export var speed = 400 #speed of player
@export var fall_gravity = 1200 #how fast player falls from jumping
@export var jump_velocity = -600 #how powerful the jump is
var screen_size #game window size
@onready var jump_sound = $JumpSound
signal game_over
var is_dead = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if is_dead:
		return
	if not is_on_floor():
		velocity.y += fall_gravity * delta
	if is_on_floor():
		velocity.y = 0
	var direction = Input.get_axis("move_left", "move_right")
	
	velocity.x = direction * speed
	
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
		jump_sound.play()
	move_and_slide()
	if global_position.y > 1000:
		is_dead = true
		game_over.emit()
		
	if not is_on_floor():
		$AnimatedSprite2D.play("jump")
	elif velocity.x != 0:
		$AnimatedSprite2D.play("walk")
	else:
		$AnimatedSprite2D.play("idle")
		
func die():
	if is_dead:
		return
	is_dead = true
	game_over.emit()

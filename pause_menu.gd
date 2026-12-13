extends CanvasLayer

@onready var pause_menu = $PauseMenu
@onready var resume_button = $PauseMenu/VBoxContainer/ResumeButton
@onready var main_menu_button = $PauseMenu/VBoxContainer/MainMenuButton
@onready var quit_button = $PauseMenu/VBoxContainer/QuitButton
@onready var pause_button = $"../HUD/PauseButton"

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	pause_menu.hide()

	resume_button.pressed.connect(_on_resume_pressed)
	pause_button.pressed.connect(toggle_pause)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()

func toggle_pause():
	get_tree().paused = not get_tree().paused
	pause_menu.visible = get_tree().paused

func _on_resume_pressed():
	get_tree().paused = false
	pause_menu.hide()

func _on_main_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_quit_pressed():
	get_tree().paused = false
	get_tree().quit()

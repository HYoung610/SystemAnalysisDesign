extends Control

@onready var new_game_button = $MenuButtons/NewGameButton
@onready var settings_button = $MenuButtons/SettingButton2
@onready var quit_button = $MenuButtons/QuitButton

@onready var settings_panel = $SettingsPanel
@onready var settings_vbox = $SettingsPanel/SettingsVBox
@onready var music_slider = $SettingsPanel/SettingsVBox/MusicSlider
@onready var sound_slider = $SettingsPanel/SettingsVBox/SoundSlider
@onready var fullscreen_button = $SettingsPanel/SettingsVBox/FullscreenButton
@onready var back_button = $SettingsPanel/SettingsVBox/BackButton


func _ready():
	settings_panel.hide()

	new_game_button.pressed.connect(_on_new_game_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	back_button.pressed.connect(_on_back_pressed)
	fullscreen_button.toggled.connect(_on_fullscreen_toggled)
	music_slider.value_changed.connect(_on_music_slider_changed)
	sound_slider.value_changed.connect(_on_sound_slider_changed)

	$ThemeSelectionPanel/ThemeVBox/BackButton.pressed.connect(_on_back_pressed)
	$ThemeSelectionPanel/ThemeVBox/DesertButton.pressed.connect(_on_desert_pressed)
	$ThemeSelectionPanel/ThemeVBox/SnowButton.pressed.connect(_on_snow_pressed)
	$ThemeSelectionPanel/ThemeVBox/LavaButton.pressed.connect(_on_lava_pressed)

func _on_new_game_pressed():
	$ThemeSelectionPanel.show()
	$MenuButtons.hide()


func _on_settings_pressed():
	$MenuButtons.hide()
	settings_panel.show()


func _on_back_pressed():
	settings_panel.hide()
	$MenuButtons.show()
	$ThemeSelectionPanel.hide()


func _on_fullscreen_toggled(enabled):
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_quit_pressed():
	get_tree().quit()


func _on_music_slider_changed(value):
	var bus = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value / 100.0))


func _on_sound_slider_changed(value):
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value / 100.0))


func _on_desert_pressed():
	get_tree().root.set_meta("selected_theme", "desert")
	get_tree().change_scene_to_file("res://main.tscn")


func _on_snow_pressed():
	get_tree().root.set_meta("selected_theme", "snow")
	get_tree().change_scene_to_file("res://main.tscn")
func _on_lava_pressed():
	get_tree().root.set_meta("selected_theme", "lava")
	get_tree().change_scene_to_file("res://main.tscn")	

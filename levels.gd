extends Node2D

var current_level = null

var desert_scene = preload("res://desert_level.tscn")
var snow_scene = preload("res://snow_level.tscn")
var lava_scene = preload("res://lava_level.tscn")


func _ready():
	load_level(desert_scene)


func load_level(level_scene):

	if current_level != null:
		remove_child(current_level)
		current_level.queue_free()

	current_level = level_scene.instantiate()

	add_child(current_level)


func load_desert():
	load_level(desert_scene)


func load_snow():
	load_level(snow_scene)
func load_lava():
	load_level(lava_scene)	



	

extends Node2D
@onready var hero_mouse_scene = preload("res://HeroMouse/HeroMouse.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var hero = hero_mouse_scene.instantiate()
	add_child(hero)
	var camera = hero.get_node("Camera2D")
	camera.make_current()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends CharacterBody2D

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var state_machine: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
const SPEED = 400.0

func _ready() -> void:
	state_machine.travel("idle_right")
	pass

func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO
	
	if Input.is_action_pressed("right"):
		direction.x = 1
		state_machine.travel("walk_right")
	elif Input.is_action_pressed("Left"):
		direction.x = -1
		state_machine.travel("walk_left")
	else :
		direction.x = 0
		if direction.x == 0 and state_machine.get_current_node() == "walk_right":
			state_machine.travel("idle_right")
		elif direction.x == 0 and state_machine.get_current_node() == "walk_left":
			state_machine.travel("idle_left")

	velocity = direction * SPEED
	move_and_slide()
	pass

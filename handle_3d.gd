
extends Area3D

var MAIN

var INTERACT_BUTTON: Button
var INTERACT_PROMPT: Node3D

var PLAYER_IN_RANGE = false
var INTERACTING = false

var PIVOT: Node3D
var ROTATE_SPEED = 3.0
var ORIGINAL_ROTATE = 0.0

var INTERACT_METER: ProgressBar

@export var METER_VALUE = 5.0
var METER_FILL_SPEED = 2.0
var METER_DRAIN_SPEED = 1.75
var METER_COMPLETE = false

@onready var AUDIO = $crank

func _ready() -> void:
	INTERACT_BUTTON = get_tree().get_first_node_in_group("interact_button") as Button
	INTERACT_PROMPT = get_tree().get_first_node_in_group("interact_prompt") as Node3D

	if INTERACT_BUTTON == null:
		push_error("Interact button not found!")
		return

	if INTERACT_PROMPT == null:
		push_error("Interact prompt not found!")
		return

	INTERACT_PROMPT.hide()

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

	INTERACT_BUTTON.button_down.connect(_on_interact_down)
	INTERACT_BUTTON.button_up.connect(_on_interact_up)
	
	MAIN = get_tree().current_scene
	
	PIVOT = get_tree().get_first_node_in_group("pivot")
	ORIGINAL_ROTATE = PIVOT.rotation.x
	
	INTERACT_METER = get_tree().get_first_node_in_group("progress") as ProgressBar
	INTERACT_METER.value = 0.0

func _process(_delta: float) -> void:
	# Keyboard input
	if PLAYER_IN_RANGE:
		if Input.is_action_just_pressed("interact"):
			_on_interact_down()

		if Input.is_action_just_released("interact"):
			_on_interact_up()
	if INTERACTING and PLAYER_IN_RANGE and MAIN.SPAWN:
		PIVOT.rotation.x -= ROTATE_SPEED * _delta
		METER_VALUE += METER_FILL_SPEED * _delta
		if !AUDIO.playing:
			AUDIO.play()
		
	else:
		if MAIN.SPAWN:
			METER_VALUE -= METER_DRAIN_SPEED * _delta
		AUDIO.stop()
	
	METER_VALUE = clampf(METER_VALUE, 0.0, 100.0)
	INTERACT_METER.value = METER_VALUE
	# Hold interaction
	


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		PLAYER_IN_RANGE = true
		INTERACT_PROMPT.show()


func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		PLAYER_IN_RANGE = false
		INTERACTING = false
		INTERACT_PROMPT.hide()


func _on_interact_down() -> void:
	MAIN.SPAWN = true
	if not PLAYER_IN_RANGE:
		return
	
	INTERACTING = true
	print("Started holding interact!")


func _on_interact_up() -> void:
	INTERACTING = false
	print("Released interact!")


extends Area3D

var SPEED = 18.0
const RANGE = 60.0
var VELOCITY = Vector3.ZERO
var PLAYER: Node3D = null
var TRAVEL_DISTANCE = 0.0
var HANDLE
var DESTROYED = false

@onready var WARNING = $AudioStreamPlayer3D2

func initialize() -> void:
	PLAYER = get_tree().get_first_node_in_group("player") as Node3D
	if PLAYER == null:
		return

	var DIRECTION = (PLAYER.global_position - global_position).normalized()
	VELOCITY = DIRECTION * SPEED

	HANDLE = get_tree().get_first_node_in_group("handle") as Area3D

	if WARNING != null:
		WARNING.play()


func _process(delta: float) -> void:
	if DESTROYED:
		return

	global_position += VELOCITY * delta
	TRAVEL_DISTANCE += VELOCITY.length() * delta

	if TRAVEL_DISTANCE >= RANGE:
		destroy_meteor()
		return

	if HANDLE != null:
		SPEED = 18.0 + (HANDLE.METER_VALUE / 25.0)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.set("DEAD", true)
		destroy_meteor()


func destroy_meteor() -> void:
	if DESTROYED:
		return
	DESTROYED = true
	if WARNING != null:
		WARNING.stop()
	queue_free()

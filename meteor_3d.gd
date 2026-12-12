
extends Area3D

var SPEED = 18.0
const RANGE = 200.0
var VELOCITY = Vector3.ZERO
var PLAYER: Node3D = null
var TRAVEL_DISTANCE = 0.0
var HANDLE

func initialize() -> void:
	PLAYER = get_tree().get_first_node_in_group("player") as Node3D
	if PLAYER == null:
		return
	var DIRECTION = (PLAYER.global_position - global_position).normalized()
	VELOCITY = DIRECTION * SPEED
	HANDLE = get_tree().get_first_node_in_group("handle") as Area3D


func _process(delta: float) -> void:
	global_position += VELOCITY * delta
	TRAVEL_DISTANCE += VELOCITY.length() * delta
	if TRAVEL_DISTANCE >= RANGE:
		queue_free()
	SPEED = 18 + (HANDLE.METER_VALUE / 25)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.set("DEAD", true)
		queue_free()


extends Node3D

const METEOR_3D = preload("res://meteor_3d.tscn")
@onready var AUDIO = $AudioStreamPlayer3D



@export var SPAWN: bool = false
var SPAWN_TIMER = 0.0
var SPAWN_INTERVAL = 5.0
var CENTER_NODE: Node3D
var METEOR_MARKER: Marker3D
var ANGLE = 0.0
var RADIUS = 35.0
var ORBIT_SPEED = 0.25
var HANDLE

func _ready() -> void:
	CENTER_NODE = get_tree().get_first_node_in_group("center") as Node3D
	METEOR_MARKER = get_tree().get_first_node_in_group("meteor_marker") as Marker3D

	if CENTER_NODE == null:
		return

	if METEOR_MARKER == null:
		return
	
	HANDLE = get_tree().get_first_node_in_group("handle")


func _process(delta: float) -> void:
	if SPAWN:
		SPAWN_TIMER += delta
		if SPAWN_TIMER >= SPAWN_INTERVAL:
			SPAWN_TIMER -= SPAWN_INTERVAL
			spawn_meteor()
	_update_orbit(delta)
	SPAWN_INTERVAL = 5.0 - (HANDLE.METER_VALUE / 50)
	if !AUDIO.playing:
		AUDIO.play()


func _update_orbit(delta: float) -> void:
	if CENTER_NODE == null or METEOR_MARKER == null:
		return
	ANGLE += ORBIT_SPEED * delta
	METEOR_MARKER.global_position = Vector3(
		CENTER_NODE.global_position.x + cos(ANGLE) * RADIUS,
		METEOR_MARKER.global_position.y,
		CENTER_NODE.global_position.z + sin(ANGLE) * RADIUS
	)


func spawn_meteor() -> void:
	if METEOR_MARKER == null:
		return
	var NEW_METEOR = METEOR_3D.instantiate()
	get_tree().current_scene.add_child(NEW_METEOR)
	NEW_METEOR.global_position = METEOR_MARKER.global_position
	NEW_METEOR.initialize()

extends CanvasLayer
var HANDLE
var PLAYER
var MAIN
var VOID_3D
var GAME_WIN
@onready var AUDIO = $AudioStreamPlayer3D
var SOUND_PLAYED = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	HANDLE = get_tree().get_first_node_in_group("handle") as Area3D
	PLAYER = get_tree().get_first_node_in_group("player") as Node3D
	VOID_3D = get_tree().get_first_node_in_group("void") as Node3D
	GAME_WIN = get_tree().get_first_node_in_group("win") as CanvasLayer
	MAIN = get_tree().current_scene
	hide() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if HANDLE.METER_VALUE <= 0.0 or PLAYER.DEAD or VOID_3D.VOID:
		if !GAME_WIN.WIN:
			show()
			if !SOUND_PLAYED:
				AUDIO.play()
				SOUND_PLAYED = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			PLAYER.can_move = false
			MAIN.SPAWN = false
		


func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn") # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit() # Replace with function body.

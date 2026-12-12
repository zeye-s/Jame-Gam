extends Node3D
var SPRITE
var VIEWPORT

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SPRITE = get_tree().get_first_node_in_group("sprite") as Sprite3D
	VIEWPORT = get_tree().get_first_node_in_group("viewport") as SubViewport
	
	SPRITE.texture = VIEWPORT.get_texture()
	# Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

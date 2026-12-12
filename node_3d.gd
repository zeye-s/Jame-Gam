extends Node3D
@onready var SPRITE: Sprite3D = $Sprite3D
@onready var VIEWPORT: SubViewport = $SubViewport

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SPRITE.texture = VIEWPORT.get_texture()
	hide() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

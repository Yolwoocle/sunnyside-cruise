extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		child.rotation = randf_range(0, TAU)
		child.scale = Vector2.ONE * randf_range(0.4, 0.6)
		
		var v = randf_range(0.5, 1.0)
		child.modulate = Color(v, v, v, 1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

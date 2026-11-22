@tool
extends Node2D

@export_tool_button("sync") var sync = func():
	for child in $Node2D.get_children():
		print(child)
		var rect = (child as ColorRect)
		(rect.material as ShaderMaterial).set_shader_parameter("overall_time_scale", 2.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in $Node2D.get_children():
		print(child)
		var rect = (child as ColorRect)
		(rect.material as ShaderMaterial).set_shader_parameter("overall_time_scale", 2.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends CanvasLayer

func _ready() -> void:
	layer = 128
	var overlay := ColorRect.new()
	overlay.color = Color(1, 1, 1, 1)
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var mat := ShaderMaterial.new()
	mat.shader = load("res://shaders/military_grain.gdshader")
	overlay.material = mat
	add_child(overlay)

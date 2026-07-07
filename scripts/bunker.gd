extends Control

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)

	var background := ColorRect.new()
	add_child(background)
	background.color = Color(0.05, 0.06, 0.05)
	background.set_anchors_preset(Control.PRESET_FULL_RECT)

	var header := Label.new()
	add_child(header)
	header.text = "SALLE DE COMMANDEMENT - JOUR 1, 04H31"
	header.add_theme_font_size_override("font_size", 28)
	header.add_theme_color_override("font_color", Color(0.8, 0.75, 0.4))
	header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	header.set_anchors_preset(Control.PRESET_CENTER_TOP)
	header.position = Vector2(-400, 60)
	header.size = Vector2(800, 40)

	var info := Label.new()
	add_child(info)
	info.text = "Le moteur narratif et la premiere transmission radio arrivent a la prochaine etape."
	info.add_theme_font_size_override("font_size", 16)
	info.add_theme_color_override("font_color", Color(0.55, 0.55, 0.55))
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info.set_anchors_preset(Control.PRESET_CENTER)
	info.position = Vector2(-300, -10)
	info.size = Vector2(600, 40)

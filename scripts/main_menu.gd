extends Control

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)

	var background := ColorRect.new()
	background.color = Color(0.09, 0.08, 0.07)
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var title := Label.new()
	title.text = "KIREKEYNO"
	title.add_theme_font_size_override("font_size", 64)
	title.add_theme_color_override("font_color", Color(0.85, 0.7, 0.3))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_anchors_preset(Control.PRESET_CENTER_TOP)
	title.position = Vector2(-250, 120)
	title.size = Vector2(500, 90)
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Prototype - propulse par Godot 4"
	subtitle.add_theme_font_size_override("font_size", 18)
	subtitle.add_theme_color_override("font_color", Color(0.6, 0.6, 0.6))
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.set_anchors_preset(Control.PRESET_CENTER_TOP)
	subtitle.position = Vector2(-250, 200)
	subtitle.size = Vector2(500, 30)
	add_child(subtitle)

	var start_button := Button.new()
	start_button.text = "NOUVELLE PARTIE"
	start_button.set_anchors_preset(Control.PRESET_CENTER)
	start_button.position = Vector2(-100, -20)
	start_button.size = Vector2(200, 40)
	start_button.pressed.connect(_on_start_pressed)
	add_child(start_button)

func _on_start_pressed() -> void:
	print("Nouvelle partie : a construire a l'etape suivante !")

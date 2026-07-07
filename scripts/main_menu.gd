extends Control

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)

	var background := ColorRect.new()
	add_child(background)
	background.color = Color(0.09, 0.08, 0.07)
	background.set_anchors_preset(Control.PRESET_FULL_RECT)

	var title := Label.new()
	add_child(title)
	title.text = "KIREKEYNO"
	title.add_theme_font_size_override("font_size", 64)
	title.add_theme_color_override("font_color", Color(0.85, 0.7, 0.3))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_anchors_preset(Control.PRESET_CENTER_TOP)
	title.position = Vector2(-250, 120)
	title.size = Vector2(500, 90)

	var subtitle := Label.new()
	add_child(subtitle)
	subtitle.text = "Prototype - propulse par Godot 4"
	subtitle.add_theme_font_size_override("font_size", 18)
	subtitle.add_theme_color_override("font_color", Color(0.6, 0.6, 0.6))
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.set_anchors_preset(Control.PRESET_CENTER_TOP)
	subtitle.position = Vector2(-250, 200)
	subtitle.size = Vector2(500, 30)

	var start_button := Button.new()
	add_child(start_button)
	start_button.text = "NOUVELLE PARTIE"
	start_button.set_anchors_preset(Control.PRESET_CENTER)
	start_button.position = Vector2(-100, -20)
	start_button.size = Vector2(200, 40)
	start_button.pressed.connect(_on_start_pressed)

func _on_start_pressed() -> void:
	SceneTransition.goto_scene("res://scenes/bunker.tscn")

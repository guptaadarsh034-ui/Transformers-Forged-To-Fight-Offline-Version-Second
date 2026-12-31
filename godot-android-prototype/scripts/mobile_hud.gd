extends CanvasLayer

signal attack_pressed
signal interact_pressed
var status_label: Label

func _ready() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)
	status_label = Label.new()
	status_label.position = Vector2(20, 18)
	status_label.add_theme_font_size_override("font_size", 22)
	status_label.add_theme_color_override("font_color", Color(0.7, 0.92, 1))
	root.add_child(status_label)
	_add_hold_button(root, "▲", Vector2(105, -175), "move_forward")
	_add_hold_button(root, "▼", Vector2(105, -75), "move_back")
	_add_hold_button(root, "◀", Vector2(5, -125), "move_left")
	_add_hold_button(root, "▶", Vector2(205, -125), "move_right")
	_add_action_button(root, "STRIKE", Vector2(-170, -120), attack_pressed)
	_add_action_button(root, "DRIVE", Vector2(-170, -45), interact_pressed)

func _add_hold_button(root: Control, caption: String, offset: Vector2, action: String) -> void:
	var b := Button.new()
	b.text = caption
	b.custom_minimum_size = Vector2(88, 76)
	b.anchor_left = 0.0
	b.anchor_top = 1.0
	b.anchor_right = 0.0
	b.anchor_bottom = 1.0
	b.position = offset
	b.button_down.connect(func(): Input.action_press(action))
	b.button_up.connect(func(): Input.action_release(action))
	root.add_child(b)

func _add_action_button(root: Control, caption: String, offset: Vector2, signal_ref: Signal) -> void:
	var b := Button.new()
	b.text = caption
	b.custom_minimum_size = Vector2(135, 65)
	b.anchor_left = 1.0
	b.anchor_top = 1.0
	b.anchor_right = 1.0
	b.anchor_bottom = 1.0
	b.position = offset
	b.pressed.connect(func(): signal_ref.emit())
	root.add_child(b)

func set_status(message: String) -> void:
	if status_label != null:
		status_label.text = message

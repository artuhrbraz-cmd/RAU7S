extends CanvasLayer

func _ready() -> void:
    if not OS.has_feature("mobile"):
        return
    var root := Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)
    _make_button(root, "▲", "move_forward", Vector2(112, -168), Vector2(64, 64))
    _make_button(root, "▼", "move_back", Vector2(112, -48), Vector2(64, 64))
    _make_button(root, "◀", "move_left", Vector2(42, -108), Vector2(64, 64))
    _make_button(root, "▶", "move_right", Vector2(182, -108), Vector2(64, 64))
    _make_button(root, "ATAQUE", "attack", Vector2(-130, -105), Vector2(112, 72))
    _make_button(root, "PULO", "jump", Vector2(-130, -190), Vector2(92, 62))
    _make_button(root, "CORRER", "sprint", Vector2(-255, -105), Vector2(112, 72))

func _make_button(parent: Control, label: String, action: String, offset: Vector2, size: Vector2) -> void:
    var button := Button.new()
    button.text = label
    button.custom_minimum_size = size
    button.position = Vector2(0, 0)
    button.anchor_left = 0.0 if offset.x >= 0 else 1.0
    button.anchor_right = button.anchor_left
    button.anchor_top = 1.0
    button.anchor_bottom = 1.0
    button.offset_left = offset.x
    button.offset_right = offset.x + size.x
    button.offset_top = offset.y
    button.offset_bottom = offset.y + size.y
    button.modulate = Color(1, 1, 1, 0.82)
    button.button_down.connect(func(): Input.action_press(action))
    button.button_up.connect(func(): Input.action_release(action))
    parent.add_child(button)

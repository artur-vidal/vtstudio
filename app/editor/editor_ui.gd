extends Node

const FADE_DURATION := 0.2
const UI_ROOTS := &"editor_ui_roots"
const HIDDEN_HUD := &"editor_hidden_hud"
const OUTLINE_OBJECTS := &"editor_outline_objects"

var _shown := true
var _fade: Tween


static func add_ui_root(layer: CanvasLayer) -> Control:
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(root)
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_to_group(UI_ROOTS)
	return root


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed(&"toggle_ui", false, true):
		return
	get_viewport().set_input_as_handled()
	_shown = not _shown
	if _shown:
		remove_from_group(HIDDEN_HUD)
	else:
		add_to_group(HIDDEN_HUD)
	get_tree().call_group(OUTLINE_OBJECTS, &"_refresh_visual_state")
	if _fade:
		_fade.kill()
	_fade = create_tween().set_parallel(true)
	var target := 1.0 if _shown else 0.0
	for root: Control in get_tree().get_nodes_in_group(UI_ROOTS):
		root.show()
		_fade.tween_property(root, "modulate:a", target, FADE_DURATION * absf(target - root.modulate.a))
		if not _shown:
			_fade.finished.connect(root.hide, CONNECT_ONE_SHOT)

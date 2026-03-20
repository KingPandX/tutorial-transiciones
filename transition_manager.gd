extends CanvasLayer
class_name TransManager

@onready var color_rect: ColorRect = $ColorRect
var on_transition : bool

func change_scene(scene : String) -> void:
	if on_transition: return
	on_transition = true
	await fade_out().finished
	get_tree().change_scene_to_file(scene)
	await fade_in().finished
	on_transition = false

func fade_out() -> Tween:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(color_rect, "color:a", 1.0, 0.3)
	return tween

func fade_in() -> Tween:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	tween.tween_property(color_rect, "color:a", 0.0, 0.3)
	return tween

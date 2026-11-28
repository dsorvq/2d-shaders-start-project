extends Sprite2D


func _ready() -> void:
	var tween = create_tween()

	tween.tween_property(material, 'shader_parameter/position_offset', 5, 1.0)
	tween.tween_property(material, 'shader_parameter/position_offset', 0, 1.0)

	tween.tween_property(material, 'shader_parameter/circle_size', 0, 1.0)
	tween.tween_property(material, 'shader_parameter/circle_size', 1.0, 1.0)


func _process(delta: float) -> void:
	pass

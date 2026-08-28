extends Node2D
class_name ArmAttack


func _ready() -> void:
	await get_tree().create_timer(0.6).timeout
	attack()

func attack():
	$ColorRect.hide()
	var tween := create_tween()
	tween.tween_property($HurtBox, "position:y",-480,0.05).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	await tween.finished
	await get_tree().create_timer(0.2).timeout
	tween = create_tween()
	tween.tween_property($HurtBox, "position:y",0,0.05).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	await tween.finished
	queue_free()

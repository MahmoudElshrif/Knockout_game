extends EnemyState
class_name EnemyStateTrackJump

@export var height := 100

var tween : Tween

func enter(prev_state : String):
	super.enter(prev_state)
	var target :float= root.enemy.target.global_position.x
	target += randf_range(-200,200)
	tween = create_tween()
	tween.tween_property(root.enemy,"global_position",Vector2(target,height),0.4).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.parallel().tween_property(root.enemy,"global_rotation_degrees",90,0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	await tween.finished
	await get_tree().create_timer(0.4)
	
	parent.switch_to("slam")

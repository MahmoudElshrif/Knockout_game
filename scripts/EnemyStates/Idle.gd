extends EnemyState
class_name EnemyStateIdle


var tween : Tween

func enter(prev_state : String):
	super.enter(prev_state)
	if(prev_state != ""):
		tween = create_tween()
		tween.tween_property(root.enemy,"global_position",root.enemy.original_pos,0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
		tween.parallel().tween_property(root.enemy,"global_rotation_degrees",0,0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)

	

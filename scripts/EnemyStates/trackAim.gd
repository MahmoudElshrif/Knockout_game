extends EnemyState
class_name EnemyStateTrackAim


var tween : Tween

func enter(prev_state : String):
	super.enter(prev_state)
	
	tween = create_tween()
	
	tween.tween_property(root.enemy,"global_rotation_degrees",0,0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)

	$Timer.start()

func exit(new_state : String):
	super.exit(new_state)
	
	root.enemy.velocity.y = 0

func _on_timer_timeout() -> void:
	parent.switch_to("jump")

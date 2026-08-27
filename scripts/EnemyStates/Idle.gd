extends EnemyState
class_name EnemyStateIdle



func enter(prev_state : String):
	super.enter(prev_state)
	if(prev_state != ""):
		root.enemy.global_position.x = root.enemy.original_pos.x
	

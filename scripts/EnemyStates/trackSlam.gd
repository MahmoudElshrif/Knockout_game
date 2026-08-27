extends EnemyState
class_name EnemyStateTrackSlam


signal finished_attack

var prev_y : float = -412124123
var finished := false

func enter(prev_state : String):
	super.enter(prev_state)
	finished = false
	root.enemy.velocity.y = 4000

func update(delta : float):
	super.update(delta)
	
	
	if(prev_y == root.enemy.global_position.y and not finished):
		finished = true
		await get_tree().create_timer(0.05).timeout
		finished_attack.emit()
	
	prev_y = root.enemy.global_position.y

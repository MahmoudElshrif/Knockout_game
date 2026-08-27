extends EnemyState
class_name EnemyStateTrack


func update(delta : float):
	
	root.enemy.global_position = Vector2(root.enemy.target.global_position.x,200)
	
	super.update(delta)

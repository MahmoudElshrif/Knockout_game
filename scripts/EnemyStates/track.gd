extends EnemyState
class_name EnemyStateTrack

var slams := 3


func enter(prev_state : String):
	super.enter(prev_state)
	
	slams = randi_range(3,6)


func update(delta : float):	
	super.update(delta)


func _on_slam_finished_attack() -> void:
	slams -= 1
	
	if(slams <= 0):
		EventBus.start_player_turn.emit()
	else:
		switch_to("aim")

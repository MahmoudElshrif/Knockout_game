extends EnemyState
class_name EnemyStateArmsattack

const ARM := preload("res://arm_attack.tscn")

var summon_index := -1

func enter(prev_state : String):
	super.enter(prev_state)
	summon_index = -1
	$Timersummon.start()

func exit(new_state : String):
	super.exit(new_state)
	
	$Timersummon.stop()

func _on_timersummon_timeout() -> void:
	var arm :Node2D= ARM.instantiate()
	get_parent().add_child(arm)
	var newindex := randi_range(3,7)
	while(newindex == summon_index):
		newindex = randi_range(3,7)
	arm.global_position = Vector2(50 + newindex * 153.0,Global.groundlevel)
	summon_index = newindex

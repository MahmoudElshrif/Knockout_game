extends Node2D
class_name AttackIndicator


func hit():
	queue_free()

func miss():
	var tween :Tween= create_tween()
	
	tween.tween_property(self,"modulate:a",0.,0.25)
	tween.tween_callback(func(): queue_free())

extends CharacterBody2D
class_name Enemy


var target : Node2D
var original_pos : Vector2

func _ready() -> void:
	original_pos = global_position
	target = Global.player


func _physics_process(delta: float) -> void:
	if(not target):
		target = Global.player
	
	
	move_and_slide()

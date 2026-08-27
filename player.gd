class_name SmallFighter
extends CharacterBody2D


@export var attack_height :float= 300

@onready var start_y : float = global_position.y

var is_attacking := false
var attack_tween : Tween

var is_dodging := false

func _ready() -> void:
	EventBus.start_player_turn.connect(enter_turn_state)
	EventBus.start_enemy_turn.connect(enter_enemy_state)
	enter_turn_state()

func enter_turn_state():
	is_dodging = false

func enter_enemy_state():
	is_dodging = true

func _start_attack():
	$attacktimer.start()
	is_attacking = true
	if(attack_tween):
		attack_tween.kill()
	
	attack_tween = create_tween()
	global_position.y = start_y
	attack_tween.tween_property(self,"global_position:y",start_y - attack_height,$attacktimer.wait_time / 2.).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	attack_tween.tween_property(self,"global_position:y",start_y,$attacktimer.wait_time / 2.).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC)
	attack_tween.tween_callback(func () : is_attacking = false)

func attack(power : int):
	print(power)

func calc_attack_power():
	var height := start_y - global_position.y
	print(height)
	if(height > attack_height * 0.81):
		return 2
	elif(height > attack_height * 0.21):
		return 1
	else:
		return 0

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("ui_accept")):
		if(not is_attacking):
			_start_attack()
		else:
			attack(calc_attack_power())

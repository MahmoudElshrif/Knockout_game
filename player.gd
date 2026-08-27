class_name SmallFighter
extends CharacterBody2D


const ATTACK_BAR := preload("res://attack_bar.tscn")

@export var attack_height :float= 300
@export var movement_speed : float = 300
@export var jump_height : float = 400
@export var grav : float = 10.

@onready var start_y : float = global_position.y

var attack_power : int = 0

var is_attacking := false
var attack_tween : Tween

var is_dodging := false
var bar : AttackBar

func _ready() -> void:
	EventBus.start_player_turn.connect(enter_turn_state)
	EventBus.start_enemy_turn.connect(enter_enemy_state)
	
	enter_turn_state()
	
	bar = ATTACK_BAR.instantiate()
	get_parent().add_child.call_deferred(bar)
	bar.hide()
	bar.global_position = global_position
	
	Global.player = self
	
func enter_turn_state():
	is_dodging = false

func enter_enemy_state():
	is_dodging = true

func _start_attack():
	
	bar.global_position.x = global_position.x
	bar.show()
	
	$attacktimer.start()
	is_attacking = true
	if(attack_tween):
		attack_tween.kill()
	attack_power = 0
	attack_tween = create_tween()
	global_position.y = start_y
	attack_tween.tween_property(self,"global_position:y",start_y - attack_height,$attacktimer.wait_time / 2.).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	#attack_tween.tween_callback(func () : attack(attack))

func attack(power : int):
	is_attacking = false
	print(power)
	
	bar.hide()
	
	EventBus.start_enemy_turn.emit()

func calc_attack_power():
	var height := start_y - global_position.y
	if(height > attack_height * 0.81):
		return 2
	elif(height > attack_height * 0.21):
		return 1
	else:
		return 0

func _input(event: InputEvent) -> void:
	if(not is_dodging):
		if(event.is_action_pressed("ui_accept")):
			if(not is_attacking):
				_start_attack()
			else:
				attack(calc_attack_power())

func jump():
	velocity.y = -jump_height
func _handle_movement():
	var move_dir := Input.get_axis("left","right")
	
	
	var vel = move_dir * movement_speed
	
	if(Input.is_action_pressed("sprint")):
		vel *= 2.4
	
	velocity.x = vel
	
	if(Input.is_action_just_pressed("jump")):
		$buffer.start()
		
	
	if(velocity.y < 0 and Input.is_action_just_released("jump")):
		velocity.y = 0
	
	if(is_on_floor()):
		if($buffer.time_left > 0):
			$buffer.stop()
			jump()
	
	velocity.y += grav
	
	move_and_slide()
	
func _physics_process(delta: float) -> void:
	if(is_dodging):
		_handle_movement()
		
	

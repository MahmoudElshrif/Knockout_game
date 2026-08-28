extends CharacterBody2D
class_name Enemy


var target : Node2D
var original_pos : Vector2

var health := 20

var phase := 0

func _ready() -> void:
	original_pos = global_position
	target = Global.player
	EventBus.damage_enemy.connect(damage)

func damage(power : int):
	health -= power
	if(health <= 0):
		$ColorRect.color = Color.GREEN
		phase += 1
		EventBus.enenmy_knockout.emit()
		await get_tree().create_timer(1.3).timeout
	else:
		await get_tree().create_timer(0.5).timeout

	$ColorRect.color = Color.WHITE
	EventBus.start_enemy_turn.emit()

func _physics_process(delta: float) -> void:
	if(not target):
		target = Global.player
	
	
	move_and_slide()

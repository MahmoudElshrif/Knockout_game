extends State
class_name EnemyStateMachine

@export var enemy : Enemy
@export var debuglabel : Label
@onready var attacktimer : Timer = $attacktimer

func enter(prev_state : String):
	super.enter(prev_state)
	
	EventBus.start_enemy_turn.connect(start_attack)
	EventBus.start_player_turn.connect(finish_attack)
	

func start_attack():
	switch_to("track")

func finish_attack():
	switch_to("idle")

func set_text(text):
	if(debuglabel):
		debuglabel.text = text

func get_text():
	if(debuglabel):
		return debuglabel.text
	else:
		return "None"

func update(delta : float):
	if(debuglabel.text):
		debuglabel.text = ""
	super.update(delta)


func _on_attacktimer_timeout() -> void:
	EventBus.start_player_turn.emit()

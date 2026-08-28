extends State
class_name EnemyStateMachine

@export var enemy : Enemy
@export var debuglabel : Label

func enter(prev_state : String):
	super.enter(prev_state)
	
	EventBus.start_enemy_turn.connect(start_attack)
	EventBus.start_player_turn.connect(finish_attack)

func start_attack():
	if(enemy.phase == 0):
		switch_to("track")
	else:
		switch_to("armsattack")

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

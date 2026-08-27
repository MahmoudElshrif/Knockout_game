extends State
class_name EnemyState


@export var attacktime : float

func _ready():
	root = root as EnemyStateMachine
	super._ready()

func enter(prev_state : String):
	super.enter(prev_state)
	
	root.attacktimer.start(attacktime)

func update(delta : float):
	if(not parent.is_root):
		root.set_text(root.get_text() + "/" + name)
	else:
		root.set_text(name)
	super.update(delta)

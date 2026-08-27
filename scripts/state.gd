extends Node
class_name State

@export var start_state : State
var current : State

var states : Dictionary[String,State]

var is_root : bool = false
var parent : State
var root : State

func _ready():
	if(get_parent() is not State):
		is_root = true
		root = self
		init()
		enter("")

func init():
	for i in get_children():
		if(i is State):
			states[i.name.to_lower()] = i
			i.parent = self
			i.root = root
			i.init()

func _physics_process(delta: float) -> void:
	if(is_root):
		update(delta)

func update(delta : float):
	if(current):
		current.update(delta)
	

func enter(prev_state : String):
	if(start_state):
		current = start_state
	
	
	if(current):
		current.enter("")

func exit(new_state : String):
	pass

func switch_to(state_name : String):
	state_name = state_name.to_lower()
	var next = states[state_name]
	if(current):
		current.exit(state_name)
		next.enter(current.name)
	else:
		next.enter("")
	current = next

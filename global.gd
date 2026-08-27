extends Node2D


var player_turn := true
var player : SmallFighter
var groundlevel :float =  590


func _ready() -> void:
	EventBus.switch_turns.connect(switch_turns)

func switch_turns():
	player_turn = !player_turn
	if(player_turn):
		EventBus.start_player_turn.emit()
	else:
		EventBus.start_enemy_turn.emit()

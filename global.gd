extends Node2D


@onready var scorescreen :ScoreScreen= $CanvasLayer/ScoreScreen

var player_turn := true
var player : SmallFighter
var groundlevel :float =  590
var player_knocks := 0
var enemy_knocks := 0



func _ready() -> void:
	EventBus.switch_turns.connect(switch_turns)
	
	EventBus.player_hit.connect(func(): show_score(false))
	EventBus.enenmy_knockout.connect(func(): show_score(true))

func show_score(is_player : bool):
	get_tree().paused = true
	await get_tree().create_timer(0.4).timeout
	$CanvasLayer.show()
	if(is_player):
		scorescreen.score_player(enemy_knocks)
		enemy_knocks += 1
	else:
		scorescreen.score_enemy(player_knocks)
		player_knocks += 1
	
	await get_tree().create_timer(1.).timeout
	get_tree().paused = false
	$CanvasLayer.hide()

func switch_turns():
	player_turn = !player_turn
	if(player_turn):
		EventBus.start_player_turn.emit()
	else:
		EventBus.start_enemy_turn.emit()

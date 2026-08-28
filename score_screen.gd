extends Node2D
class_name ScoreScreen


@onready var enemy := $enemy
@onready var player := $player

func score_player(index):
	if(index < player.get_child_count()):
		player.get_child(index).activate()

func score_enemy(index):
	if(index < player.get_child_count()):
		enemy.get_child(index).activate()

extends Area2D
class_name HurtBox







func _on_body_entered(body: Node2D) -> void:
	if(body is SmallFighter):
		EventBus.player_hit.emit()
		EventBus.start_player_turn.emit()

class_name AttackBar
extends Node2D

const INDICATOR := preload("res://attack_indicator.tscn")

signal hit(power: int)
signal finish

@export var move_speed: float = 400.0

@export var indicator_spacing: float = 120.0

const EDGE_ZONE := 0.2
const GOOD_ZONE := 0.45

@onready var bar: ColorRect = $ColorRect

var bars: Array[Node2D] = []

func start_attack(number: int) -> void:
	if number <= 0:
		finish.emit()
		return

	for i in number:
		var indicator := INDICATOR.instantiate()
		add_child(indicator)

		var start_x := bar.position.x + bar.size.x / 2.0
		var start_y := bar.position.y + bar.size.y + i * (indicator_spacing * randf_range(0.8,1.3))
		indicator.position = Vector2(start_x, start_y)

		bars.append(indicator)
	$cooldown.start()

func _process(delta: float) -> void:
	for indicator in bars.duplicate():
		indicator.position.y -= move_speed * delta

		if indicator.position.y <= bar.position.y:
			_on_miss(indicator) # reached the end, no hit
	
	if($cooldown.time_left > 0):
		return
	
	if Input.is_action_just_pressed("jump") and not bars.is_empty():
		var target_indicator := _get_closest_to_center()

		for indicator in bars.duplicate():
			if indicator == target_indicator:
				continue
			if indicator.position.y < target_indicator.position.y:
				_on_miss(indicator)

		if is_instance_valid(target_indicator) and bars.has(target_indicator):
			_on_hit(target_indicator, _get_power(target_indicator))


func _get_closest_to_center() -> Node2D:
	var center_y := bar.position.y + bar.size.y / 2.0

	var closest := bars[0]
	var closest_dist :float= abs(closest.position.y - center_y)

	for indicator in bars:
		var dist :float= abs(indicator.position.y - center_y)
		if dist < closest_dist:
			closest = indicator
			closest_dist = dist

	return closest


func _get_power(indicator: Node2D) -> int:
	var relative_y := indicator.position.y - bar.position.y
	var t :float= clamp(relative_y / bar.size.y, 0.0, 1.0)

	if t <= EDGE_ZONE or t >= 1.0 - EDGE_ZONE:
		return 0
	elif t <= GOOD_ZONE or t >= 1.0 - GOOD_ZONE:
		return 1
	else:
		return 2


func _on_hit(indicator: Node2D, power: int) -> void:
	bars.erase(indicator)
	hit.emit(power)
	indicator.hit()

	if bars.is_empty():
		finish.emit()


func _on_miss(indicator: Node2D) -> void:
	bars.erase(indicator)
	indicator.miss()

	if bars.is_empty():
		finish.emit()

extends Node

@onready var spawn = $"../Spawn"
@onready var string_pull_animation = $"../AnimationTree"
@onready var fake_arrow = $"../Arrow"

@onready var is_grabbed := false
@onready var both_hands := false
@onready var hands = []
@onready var distance : float = 0

@export var Spawned_arrow : PackedScene


func _process(delta: float) -> void:
	if hands.size() > 1:
		both_hands = true
		
	else:
		both_hands = false
		
	if is_grabbed == true && both_hands == true:
		distance = hands[0].global_transform.origin.distance_to(hands[1].global_transform.origin)
		
		distance = remap(distance, 0.42601, 0.8, 0, 1)
		distance = clamp(distance, 0, 1)
		fake_arrow.visible = true
		string_pull_animation["parameters/blend_position"] = distance
		

func _on_bow_grabbed(pickable: Variant, by: Variant) -> void:
	if not hands.has(by):
		hands.append(by)
		print(Time.get_ticks_msec(), "  GRAB ", by.get_parent().name, " hands: ", hands.size())
	is_grabbed = true
	print("GRAB  ", by.get_parent().name, " -> hands now: ", hands.size())


func _on_bow_released(pickable: Variant, by: Variant) -> void:
	print("RELEASE ", by.get_parent().name, " had it: ", hands.has(by))
	if hands.has(by):
		hands.erase(by)
	print("   hands now: ", hands.size())
	
	if distance >= .2:
		var new_arrow = Spawned_arrow.instantiate()
		new_arrow.rotation = spawn.global_rotation
		new_arrow.position = spawn.global_position
		add_child(new_arrow)
		new_arrow.fire(distance)
		distance = 0
	
	string_pull_animation["parameters/blend_position"] = 0
	fake_arrow.visible = false


func _on_bow_dropped(pickable: Variant) -> void:
	is_grabbed = false

extends Node2D

var laser_scn :PackedScene = preload("res://scens/projectailes/laser.tscn")
var granade_scn :PackedScene = preload("res://scens/projectailes/granade.tscn")
func _ready() -> void:
	pass


func _on_gate_player_entered_gate() -> void:
	print("player entered")


func _on_player_laserinput(pos,direction) -> void:
	var laser = laser_scn.instantiate() as Area2D
	laser.position = pos
	laser.rotation_degrees = rad_to_deg(direction.angle())
	laser.direction = direction
	$projectiles.add_child(laser)



func _on_player_granadeinput(pos,direction) -> void:
	var granade = granade_scn.instantiate() as RigidBody2D
	granade.position = pos
	granade.linear_velocity = direction * granade.speed
	print(granade.speed)
	$projectiles.add_child(granade)

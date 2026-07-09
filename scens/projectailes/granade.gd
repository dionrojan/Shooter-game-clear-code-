extends RigidBody2D

@export var speed = 200
func explo():
	$AnimationPlayer.play("explosion")
	print("exppp")

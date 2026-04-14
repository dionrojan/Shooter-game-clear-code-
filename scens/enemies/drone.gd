extends CharacterBody2D


var direction = Vector2(1,0)

func _process(_delta: float) -> void:
	velocity = direction
	move_and_slide()
	

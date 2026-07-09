extends CharacterBody2D

var can_laser :bool = true
var can_granade :bool = true
@onready var laser_time = $Timer
@onready var granade_time2 = $Timer2

signal laserinput(pos,direction)
signal granadeinput(pos,direction)

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	#PLAYER MOVEMENT
	
	var direction = Input.get_vector("left","right","up","down")  #player direction
	velocity = direction * 300 
	move_and_slide()
	#->MOVE AND SLIDE  AUTOMATICALY USERS DELTA SO NO NEED TO USE DELTA IN PROCESSS FUNCTION
	#TO INDICATE THIS USE '_delta'
	
	#ROTATE PLAYER
	look_at(get_global_mouse_position())
	
	var player_direction = (get_global_mouse_position() - position).normalized()
	if Input.is_action_pressed("action") and can_laser:
		#RANDOMLY SELECT STARTING POSTION OF LASER FORM THE THREE MARKER 3D
		var laser_markers = $laser_start_postion.get_children()
		var selected_marker = laser_markers[randi() % laser_markers.size()]
		
		$GPUParticles2D.emitting = true
		print("shoot!!")
		can_laser = false
		laser_time.start()
		laser_time.wait_time = .52

		#EMIT THE POSTION WE SELECTED
		
		laserinput.emit(selected_marker.global_position,player_direction)
	
	if Input.is_action_pressed("sec action") and can_granade:
		var granade_markers = $laser_start_postion.get_children()
		var selected_marker = granade_markers[randi() % granade_markers.size()]
		print("GRANADE")
		can_granade = false
		granade_time2.start()
		granade_time2.wait_time = 2.5
		granadeinput.emit(selected_marker.global_position,player_direction)

func _on_timer_timeout() -> void:
	can_laser = true


func _on_timer_2_timeout() -> void:
	can_granade = true

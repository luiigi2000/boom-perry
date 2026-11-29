extends RigidBody2D

var blast_count = 2
var SPEED = 1000
var direction: Vector2
var multiplier_count = 5
@onready var cam = 	get_tree().get_first_node_in_group("main_camera")
var slow_debounce = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(get_global_mouse_position()-global_position)
	linear_velocity = (get_global_mouse_position()-global_position).normalized() * SPEED

	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("blast") and blast_count >= 0:
		linear_velocity = lerp(linear_velocity,Vector2(0,0),.05)
		$AnimatedSprite2D.frame = 2
		cam.zoom = lerp(cam.zoom, Vector2(1.05, 1.05), .05)
		cam.position = lerp(cam.position,get_viewport_rect().size*Vector2(.5,.5)+(position-cam.position).normalized()*50, .05)
		$AnimatedSprite2D.rotation = lerp_angle($AnimatedSprite2D.rotation,$AnimatedSprite2D.global_position.angle_to_point(get_global_mouse_position())+PI/2,.1)
	if Input.is_action_just_released("blast") and blast_count >= 0:
		apply_central_impulse(-$AnimatedSprite2D.transform.y * 500)
		blast_count -= 2

	
func _process(delta: float) -> void:
	cam.position = lerp(cam.position,get_viewport_rect().size * Vector2(.5,.5), .05)
	cam.zoom = lerp(cam.zoom, Vector2(1, 1), 1)
	#cam.position = lerp(cam.position,position,.001)
	if not Input.is_action_pressed("blast"):
		if position.x > get_viewport_rect().size.x/2:
			$AnimatedSprite2D.rotation = lerp_angle($AnimatedSprite2D.rotation,3*PI/2,.1)
		elif position.x < get_viewport_rect().size.x/2:
			$AnimatedSprite2D.rotation = lerp_angle($AnimatedSprite2D.rotation,PI/2,.1)
		if position.y > get_viewport_rect().size.y/2:
			$AnimatedSprite2D.rotation = lerp_angle($AnimatedSprite2D.rotation,2*PI,.1)
		elif position.x < get_viewport_rect().size.y/2:
			$AnimatedSprite2D.rotation = lerp_angle($AnimatedSprite2D.rotation,PI,.1)


func _on_reset_timer_timeout() -> void:
	get_tree().reload_current_scene()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("SlowDown"):
		slow_debounce = true
		if get_colliding_bodies().size() > 2:
			Engine.time_scale = .15
		else:
			Engine.time_scale = .25

func end_slow_mow():
	Engine.time_scale = .5
	slow_debounce = false

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("SlowDown"):
		end_slow_mow()

func _on_area_2d_body_entered(body: Node2D) -> void:
	linear_velocity = linear_velocity.normalized() * SPEED
	blast_count = 2

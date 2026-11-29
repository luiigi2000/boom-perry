extends Area2D


# Called when the node enters the scene tree for the first time.
var new_pos: Vector2
func _ready() -> void:
	position = Vector2(randf_range(0,get_viewport_rect().size.x),get_viewport_rect().size.y+65)
	new_pos = Vector2(randf_range(0,get_viewport_rect().size.x),randf_range(0,get_viewport_rect().size.y-65))
	

func _physics_process(delta: float) -> void:
	position = lerp(position,new_pos,.001)



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		Autoload.lives -= 1
		for i in (3-Autoload.lives):
			get_tree().get_first_node_in_group("lives").get_child(i).visible = false
		for mine in get_tree().get_nodes_in_group("mine"):
			mine.explode()
		if Autoload.lives <= 0:
			get_tree().change_scene_to_file("res://Scenes/end_screen.tscn")
		
func explode():
	$AnimatedSprite2D.play("Explode")
	$AudioStreamPlayer2D.stream = preload("res://Assets/Audio/daviddumaisaudio-large-underwater-explosion-190270.mp3")
	$AudioStreamPlayer2D.play()
	set_deferred("monitoring",false)
	set_deferred("monitorable",false)
	await $AnimatedSprite2D.animation_finished
	visible = false
	await $AudioStreamPlayer2D.finished
	call_deferred("queue_free")

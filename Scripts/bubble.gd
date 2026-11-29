extends Area2D

@onready var score = get_tree().get_first_node_in_group("score")
@export var bubble_sounds: Array[AudioStream]

func _physics_process(delta: float) -> void:
	global_position.x -= 1
	if global_position.x < 0:
		global_position.x = get_viewport_rect().size.x
	#wrap messes ts up
	if global_position.y <= 10:
		position.y+=1
	if global_position.y >= get_viewport_rect().size.y-10:
		position.y-=1

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		Autoload.score += 1
		$AudioStreamPlayer2D.stream = bubble_sounds.pick_random()
		$AudioStreamPlayer2D.play()
		set_deferred("monitoring",false)
		set_deferred("monitorable",false)
		visible = false
		await $AudioStreamPlayer2D.finished
		queue_free()

#func _ready() -> void:
	#var tween = get_tree().create_tween().set_trans(Tween.TRANS_SINE)
	#tween.set_loops()
	#tween.tween_property(self, "position.y", position.y+randi_range(-10,10), 2)
	#tween.tween_property(self, "position.y", position.y+randi_range(-10,10), 2)

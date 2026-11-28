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
		$AnimatedSprite2D.play("Explode")
		await $AnimatedSprite2D.animation_finished
		queue_free()

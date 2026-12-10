extends CharacterBody2D


const SPEED = 300.0
func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right" , "move_up" , "move_down")
	if direction:
		velocity = direction * SPEED
		if direction.x != 0:
			$Sprite2D.flip_h = direction.x < 0
	else: 
		velocity = Vector2.ZERO
	move_and_slide()
@export var max_health: int = 100
@export var health: int = 100

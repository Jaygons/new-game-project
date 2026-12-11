extends CharacterBody2D


@export var max_speed: float = 150.0
@export var acceleration: float = 200.0
@export var friction: float = 100.0
@export var max_health: int = 100
@export var health: int = 100

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction:
		velocity = velocity.move_toward(direction * max_speed, acceleration * delta)
		if direction.x != 0 and has_node("Sprite2D"):
			$Sprite2D.flip_h = direction.x < 0
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	move_and_slide()

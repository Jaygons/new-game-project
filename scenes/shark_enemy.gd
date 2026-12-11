extends Area2D

@export var speed: float = 100.0
@export var player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player == null:
		player = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	if player == null:
		return
	
	var direction := global_position.direction_to(player.global_position)
	var velocity := direction * speed
	
	global_position += velocity * delta

	if direction.x != 0 and has_node("Sprite2D"):
		$Sprite2D.flip_h = direction.x < 0


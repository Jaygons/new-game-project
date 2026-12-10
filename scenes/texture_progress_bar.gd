extends TextureProgressBar
@export var player: CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	max_value = player.max_health
	value = player.health
func _process(_delta):
	value = player.health

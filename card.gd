extends ColorRect

@export var type: String = "paper"
@onready var sprite = $Sprite2D 
var name_to_index = ["rock", "paper", "scissors"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var index = name_to_index.find(type)
	sprite.frame = index

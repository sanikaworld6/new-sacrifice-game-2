extends Sprite2D

# Direct references to the doors
@onready var door = $AnimatedSprite2D


func _ready():
	door.animation = "Closed"

# This function is triggered when the sprite is clicked
func _input(event):
	if event is InputEventMouseButton and event.pressed:
		queue_free()
		door.animation = "Open"

extends CharacterBody2D

@export var speed: float = 300.0

@onready var purple_girl = $"../Purple Girl"
@onready var potion = $"../Potion/Area2D"

var gate_ready := false

func _ready() -> void:
	# Listen for potion clicks
	if potion:
		potion.input_event.connect(_on_potion_clicked)

func _physics_process(_delta: float) -> void:
	# Movement
	var input_vector := Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	).normalized()

	velocity = input_vector * speed
	move_and_slide()



# When potion is clicked
func _on_potion_clicked(_viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		if purple_girl:
			purple_girl.queue_free()
		gate_ready = true
		show_message("You sacrificed the girl to open the door!")

# Temporary text popup
func show_message(text: String) -> void:
	var label := Label.new()
	label.text = text
	label.position = Vector2(40, 40)
	label.add_theme_color_override("font_color", Color.WHITE)
	get_tree().root.add_child(label)

	await get_tree().create_timer(2.0).timeout
	label.queue_free()

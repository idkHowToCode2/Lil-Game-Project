extends Node
class_name PlayerInputDriver

var agent: PlayableCharacter
var intent: Intent

func _physics_process(_delta: float) -> void:
	intent.move_dir = _read_move_dir()
	
func _read_move_dir() -> Vector2:
	return Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		intent.pulse_jump_pressed()

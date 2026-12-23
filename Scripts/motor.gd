extends Node
class_name MovementMotor

var agent: PlayableCharacter
var intent: Intent

@export var move_speed: float = 6.0
@export var jump_speed: float = 6.5

func _physics_process(delta: float) -> void:
	agent.velocity = intent.move_dir * move_speed
	
	intent.clear_pulses()
	agent.move_and_slide()

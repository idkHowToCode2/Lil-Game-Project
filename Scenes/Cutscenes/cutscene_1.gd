extends Control

@onready var artwork = $Artwork
@onready var dialouge = $DialougeBox/DialougeText

var current_slide = 0

var slides = [
	{
		"image": preload("res://Artwork/Cutscene1/Unmasked1.png"),
		"text": "They may have forgotten him..."
	},
	{
		"image": preload("res://Artwork/Cutscene1/Unmasked.png"),
		"text": "But he did not forget about them."
	}
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_slide()

func show_slide():
	artwork.texture = slides[current_slide]["image"]
	dialouge.text = slides[current_slide]["text"]

func _input(event):
	if event.is_action_pressed("ui_accept") and not event.is_echo():
		current_slide += 1
		
		if current_slide >= slides.size():
			get_tree().change_scene_to_file("res://Scenes/Levels/level_1.tscn")
			return
			
		show_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

extends Panel
@onready var life_text: Label = $LifeText
@onready var red_button: TextureButton = $"../RedButton"

var lives = 10
signal lives_changed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_red_button_pressed() -> void:
	red_button.disabled = true
	lives -= 1
	life_text.text = "Lives: " + str(lives)
	if lives <= 5:
		life_text.label_settings.font_color = Color(1, 0.85, 0)
	elif lives <= 3:
		life_text.label_settings.font_color = Color(1, 0.55, 0)
	elif lives <= 1:
		life_text.label_settings.font_color = Color(0.85, 0, 0)
	lives_changed.emit(lives)

extends Node2D
@onready var life_counter: Panel = $HUD/LifeCounter
@onready var life_text: Label = $HUD/LifeCounter/LifeText
@onready var dialogue_text: Label = $HUD/DialogueText
@onready var red_button: TextureButton = $HUD/RedButton

var lowest_life_count = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	life_counter.connect("lives_changed", _on_lives_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_lives_changed(lives) -> void:
	if lives < lowest_life_count:
		lowest_life_count = lives
		if lowest_life_count == 9:
			dialogue_text.text = "What are you doing? You just lost a life."
			await get_tree().create_timer(3.0).timeout
			dialogue_text.text = "See what the red button does now? So don't click it again."
			await get_tree().create_timer(4.0).timeout
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			red_button.disabled = false
		elif lowest_life_count == 8:
			dialogue_text.text = "You just lost another life. Why?"
			await get_tree().create_timer(3.0).timeout
			dialogue_text.text = "Why are you doing this to yourself? JUST STOP CLICKING THE DANG RED BUTTON!"
			await get_tree().create_timer(4.0).timeout
			dialogue_text.text = "You're not what I think you are, are you?"
			await get_tree().create_timer(3.0).timeout
			dialogue_text.text = "No, you can't be. Just please for the both of us..."
			await get_tree().create_timer(3.0).timeout
			dialogue_text.text = "DON'T CLICK THE RED BUTTON AGAIN!"
			await get_tree().create_timer(2.0).timeout
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			red_button.disabled = false
		elif lowest_life_count == 7:
			dialogue_text.text = "You are about to-"
			await get_tree().create_timer(1.0).timeout
			dialogue_text.text = "You know what, I'm not going to just stand here."
			await get_tree().create_timer(3.0).timeout
			red_button.set_meta("Bouncing", true)
			dialogue_text.text = "You won't be catching me now!"
			await get_tree().create_timer(3.0).timeout
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			red_button.disabled = false
		elif lowest_life_count == 6:
			dialogue_text.text = "So that's not enough for you yet?"
			await get_tree().create_timer(2.5).timeout
			dialogue_text.text = "Well, if you like clicking buttons..."
			await get_tree().create_timer(2.5).timeout
			# instantiate green buttons here
			dialogue_text.text = "THEN TAKE THESE!"
			await get_tree().create_timer(2.0).timeout
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			red_button.disabled = false

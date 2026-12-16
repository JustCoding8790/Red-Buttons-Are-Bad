extends Node2D
@onready var hud: CanvasLayer = $HUD
@onready var life_counter: Panel = $HUD/LifeCounter
@onready var life_text: Label = $HUD/LifeCounter/LifeText
@onready var dialogue_text: Label = $HUD/DialogueText
@onready var red_button: TextureButton = $HUD/RedButton
@onready var green_button = load("res://scenes/green_button.tscn")

var lowest_life_count = 10
var heals = 0
var green_buttons = []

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
			for i in range(2):
				var new_button = green_button.instantiate()
				new_button.scale = red_button.scale
				green_buttons.append(new_button)
				hud.add_child(new_button)
				new_button.global_position = red_button.global_position
				if i == 0:
					new_button.set_meta("Hor_Bounce", red_button.get_meta("Hor_Bounce") * -1)
				else:
					new_button.set_meta("Ver_Bounce", red_button.get_meta("Ver_Bounce") * -1)
			dialogue_text.text = "THEN TAKE THESE!"
			await get_tree().create_timer(2.0).timeout
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			red_button.disabled = false
		elif lowest_life_count == 5:
			dialogue_text.text = "And you keep trying to harm yourself..."
			await get_tree().create_timer(3).timeout
			dialogue_text.text = "Looks like I'll have to stop you."
			await get_tree().create_timer(3).timeout
			dialogue_text.text = "I will save you, no matter what it takes."
			await get_tree().create_timer(3).timeout
			for i in range(4):
				var new_button = green_button.instantiate()
				new_button.scale = red_button.scale
				green_buttons.append(new_button)
				hud.add_child(new_button)
				new_button.global_position = red_button.global_position
				if i == 1:
					new_button.set_meta("Hor_Bounce", red_button.get_meta("Hor_Bounce") * -1)
				elif i == 2:
					new_button.set_meta("Hor_Bounce", red_button.get_meta("Hor_Bounce") * -1)
					new_button.set_meta("Ver_Bounce", red_button.get_meta("Ver_Bounce") * -1)
				elif i == 3:
					new_button.set_meta("Ver_Bounce", red_button.get_meta("Ver_Bounce") * -1)
				new_button.player_healed.connect(heal)
			dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
			await get_tree().create_timer(10).timeout
			red_button.disabled = false

func heal() -> void:
	life_counter.add_life()
	heals += 1
	if heals == 1:
		red_button.disabled = true
		dialogue_text.text = "Aha! You are now healing yourself!"
		await get_tree().create_timer(3).timeout
		dialogue_text.text = "Yes! Press it again!"
		await get_tree().create_timer(2).timeout
		dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
		await get_tree().create_timer(5).timeout
		red_button.disabled = false
	elif heals == 2:
		red_button.disabled = true
		dialogue_text.text = "That's right, save yourself."
		await get_tree().create_timer(2).timeout
		dialogue_text.text = "Sorry, but this is for your own good."
		await get_tree().create_timer(3).timeout
		dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
		await get_tree().create_timer(5).timeout
		red_button.disabled = false
	elif heals == 3:
		red_button.disabled = true
		dialogue_text.text = "See? All you wanted is to just click some buttons!"
		await get_tree().create_timer(4).timeout
		dialogue_text.text = "...Right?"
		await get_tree().create_timer(2).timeout
		dialogue_text.text = "RED BUTTONS ARE BAD\nDON'T CLICK"
		await get_tree().create_timer(4).timeout
		red_button.disabled = false
	else:
		red_button.disabled = true
		await get_tree().create_timer(10).timeout
		red_button.disabled = false

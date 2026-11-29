extends Control
@onready var background: ColorRect = $HUD/Background
@onready var proceed_button: TextureButton = $HUD/ProceedButton
@onready var warning_text: Label = $HUD/WarningText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_proceed_button_pressed() -> void:
	proceed_button.disabled = true
	_fade_out()

func _fade_out() -> void:
	var tween := create_tween()
	tween.tween_property(proceed_button, "modulate:a", 0.0, 2)
	tween.tween_property(warning_text, "modulate:a", 0.0, 2)
	tween.tween_property(background, "modulate:a", 0.0, 3)
	await tween.finished
	self.queue_free()

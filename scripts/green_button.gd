extends TextureButton

signal player_healed
var screen_size
var scaled_size = size.x * scale.x
var speed = 150

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scaled_size = size.x * scale.x
	screen_size = get_viewport_rect().size
	global_position.x += get_meta("Hor_Bounce") * speed * delta
	global_position.y += get_meta("Ver_Bounce") * speed * delta
	if global_position.x + scaled_size >= screen_size.x or global_position.x <= 0:
		set_meta("Hor_Bounce", get_meta("Hor_Bounce") * -1)
	if global_position.y + scaled_size >= screen_size.y  or global_position.y <= 0:
		set_meta("Ver_Bounce", get_meta("Ver_Bounce") * -1)


func _on_green_button_pressed() -> void:
	player_healed.emit()

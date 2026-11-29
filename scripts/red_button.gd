extends TextureButton

var screen_size
var scaled_size = size.x * scale.x
var hor_bounce = 1
var ver_bounce = 1
var speed = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_meta("Bouncing"):
		screen_size = get_viewport_rect().size
		global_position.x += hor_bounce * speed * delta
		global_position.y += ver_bounce * speed * delta
		if global_position.x + scaled_size >= screen_size.x or global_position.x <= 0:
			hor_bounce *= -1
		if global_position.y + scaled_size >= screen_size.y  or global_position.y <= 0:
			ver_bounce *= -1

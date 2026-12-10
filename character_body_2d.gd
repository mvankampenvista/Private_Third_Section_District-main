extends CharacterBody2D

const SPEED = 300.0

var last_dir = Vector2.ZERO

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	Process_Movement()
	move_and_slide()

func Process_Movement() -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	if direction.length() != 0:
		last_dir = direction
	
	velocity = direction * SPEED
	
	Play_Animation(direction)
	
func Play_Animation(dir):
	if dir.x > 0:
		animated_sprite_2d.play("Walk-Right")
	elif dir.x < 0:
		animated_sprite_2d.play("Walk-Left")
	elif dir.y > 0:
		animated_sprite_2d.play("Walk-Down")
	elif dir.y < 0:
		animated_sprite_2d.play("Walk-Up")
	else:
		if last_dir.x > 0:
			animated_sprite_2d.play("StandStill-Right")
		if last_dir.x < 0:
			animated_sprite_2d.play("StandStill-Left")
		if last_dir.y > 0:
			animated_sprite_2d.play("StandStill-Down")
		if last_dir.y < 0:
			animated_sprite_2d.play("StandStill-Up")

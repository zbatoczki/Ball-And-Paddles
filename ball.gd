extends CharacterBody2D

@export var starting_position: Vector2
@onready var paddle_hit_sound: AudioStreamPlayer = $paddle_hit_sound
@onready var wall_hit_sound: AudioStreamPlayer = $wall_hit_sound


var starting_velocity = [-300, 300]
var collision_data
func _ready() -> void:
	starting_position = global_position
	initialize()

func _physics_process(delta: float) -> void:
	collision_data = move_and_collide(velocity * delta)
	if collision_data:
		velocity = velocity.bounce(collision_data.get_normal())
		if not collision_data.get_collider() is StaticBody2D:
			velocity.y *= 1.1
			paddle_hit_sound.play()
		else: wall_hit_sound.play()
			
		

func initialize() -> void:
	global_position = starting_position
	velocity = Vector2.ZERO
	await get_tree().create_timer(1).timeout
	velocity = Vector2(starting_velocity.pick_random(), starting_velocity.pick_random())

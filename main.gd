extends Node

@onready var paddle_left: CharacterBody2D = $paddle_left
@onready var paddle_right: CharacterBody2D = $paddle_right
@onready var ball: CharacterBody2D = $ball
@onready var paddle_left_score_label: Label = %player1_score_label
@onready var paddle_right_score_label: Label = %player2_score_label
@onready var score_sound: AudioStreamPlayer = $score_sound

@export var paddle_speed: int = 1000

var paddle_left_score = 0
var paddle_right_score = 0

func _physics_process(delta):
	paddle_left.move_and_collide(Vector2(0, paddle_speed * Input.get_axis("paddle_left_up", "paddle_left_down") * delta))
	paddle_right.move_and_collide(Vector2(0, paddle_speed * Input.get_axis("paddle_right_up", "paddle_right_down") * delta))

func on_ball_exited_screen() -> void:
	if ball.global_position.x < 0:
		paddle_right_score += 1
		paddle_right_score_label.text = str(paddle_right_score)
	else:
		paddle_left_score += 1
		paddle_left_score_label.text = str(paddle_left_score)
	score_sound.play()
	ball.initialize()


func on_reset_button_pressed() -> void:
	get_tree().reload_current_scene()

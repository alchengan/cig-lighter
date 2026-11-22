extends Node3D

@export_group("FOV")
@export var min_fov := 75.0 # degrees
@export var max_fov := 90.0 # degrees
@export var max_velocity := 60.0 # m/s
@export var fov_speed := 5.0 # degrees/s

@export_group("Sway")
@export var default_cam_angle := -180.0 # degrees
@export var max_cam_angle := 15.0 # degrees
@export var max_ang_vel := 3.0 # radians
@export var cam_angle_speed := 180.0 # degrees

@onready var camera := $SpringArm3D/Camera3D
@onready var car_rb := $".."

var curr_fov := min_fov # degrees
var curr_cam_angle := default_cam_angle # degrees

func _physics_process(delta: float) -> void:
	var target_cam_fov = clampf(car_rb.linear_velocity.length() / max_velocity, 0.0, 1.0) * (max_fov - min_fov) + min_fov
	curr_fov = move_toward(curr_fov, target_cam_fov, fov_speed * delta)
	camera.fov = curr_fov
	
	var target_cam_angle = default_cam_angle + clampf(car_rb.angular_velocity.y / max_ang_vel, -1.0, 1.0) * max_cam_angle
	curr_cam_angle = move_toward(curr_cam_angle, target_cam_angle, cam_angle_speed * delta)
	rotation_degrees = Vector3(0, curr_cam_angle, 0)

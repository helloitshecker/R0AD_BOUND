@tool
extends Node3D

@onready var chassis_mesh_instance : MeshInstance3D = $"../Chassis/Mesh"
@onready var wheel_fl_mesh_instance : MeshInstance3D = $"../WheelFL/Axel/Mesh"
@onready var wheel_fr_mesh_instance : MeshInstance3D = $"../WheelFR/Axel/Mesh"
@onready var wheel_rl_mesh_instance : MeshInstance3D = $"../WheelRL/Axel/Mesh"
@onready var wheel_rr_mesh_instance : MeshInstance3D = $"../WheelRR/Axel/Mesh"
@onready var wheel_fl_ray : RayCast3D = $"../WheelFL/Axel/Ray"
@onready var wheel_fr_ray : RayCast3D = $"../WheelFR/Axel/Ray"
@onready var wheel_rl_ray : RayCast3D = $"../WheelRL/Axel/Ray"
@onready var wheel_rr_ray : RayCast3D = $"../WheelRR/Axel/Ray"
@onready var wheel_fl_ray_up : RayCast3D = $"../WheelFL/Axel/RayUp"
@onready var wheel_fr_ray_up : RayCast3D = $"../WheelFR/Axel/RayUp"
@onready var wheel_rl_ray_up : RayCast3D = $"../WheelRL/Axel/RayUp"
@onready var wheel_rr_ray_up : RayCast3D = $"../WheelRR/Axel/RayUp"
@onready var wheel_fl : Node3D = $"../WheelFL"
@onready var wheel_fr : Node3D = $"../WheelFR"
@onready var wheel_rl : Node3D = $"../WheelRL"
@onready var wheel_rr : Node3D = $"../WheelRR"
@onready var collider : CollisionShape3D = $"../Collider"

@export_category("Meshes")
@export var chassis_mesh : Mesh
@export var wheel_f_l_mesh : Mesh
@export var wheel_f_r_mesh : Mesh
@export var wheel_r_l_mesh : Mesh
@export var wheel_r_r_mesh : Mesh
@export_tool_button("Reimport", "Reload") var reimport_function = reimport
@export_tool_button("Build Collision", "MoveDown") var _build_collision = build_collision
@export_tool_button("Build Raycasts", "RayCast3D") var _build_raycasts = build_raycasts

@export_category("Adjustments")
@export var wheel_lat_distance : float :
	set(value):
		wheel_lat_distance = value
		adjust()
@export var wheel_lin_distance : float :
	set(value):
		wheel_lin_distance = value
		adjust()
@export var wheel_lin_offset : float :
	set(value):
		wheel_lin_offset = value
		adjust()
@export var wheel_height : float :
	set(value):
		wheel_height = value
		adjust()
 
func reimport() -> void:
	if not Engine.is_editor_hint():
		return
	chassis_mesh_instance.mesh = chassis_mesh
	wheel_fl_mesh_instance.mesh = wheel_f_l_mesh
	wheel_fr_mesh_instance.mesh = wheel_f_r_mesh
	wheel_rl_mesh_instance.mesh = wheel_r_l_mesh
	wheel_rr_mesh_instance.mesh = wheel_r_r_mesh

func build_collision() -> void:
	if not Engine.is_editor_hint():
		return
	collider.shape = chassis_mesh_instance.mesh.create_convex_shape()

func adjust() -> void:
	if not Engine.is_editor_hint():
		return
	
	var front : Vector3 = Vector3(0, 0, wheel_lin_distance)
	var back : Vector3 = -front
	var left : Vector3 = Vector3(wheel_lat_distance, 0, 0)
	var right : Vector3 = -left
	var offset : Vector3 = Vector3(0, 0, wheel_lin_offset)
	var height : Vector3 = Vector3(0, wheel_height, 0)
	
	wheel_fl.position = front + left + offset + height
	wheel_fr.position = front + right + offset + height
	wheel_rl.position = back + left + offset + height
	wheel_rr.position = back + right + offset + height

func build_raycasts() -> void:
	if not Engine.is_editor_hint():
		return
	
	var fl_s := wheel_fl_mesh_instance.mesh.get_aabb().size.y * 0.5
	var fr_s := wheel_fr_mesh_instance.mesh.get_aabb().size.y * 0.5
	var rl_s := wheel_rl_mesh_instance.mesh.get_aabb().size.y * 0.5
	var rr_s := wheel_rr_mesh_instance.mesh.get_aabb().size.y * 0.5
	
	wheel_fl_ray.target_position.y = -fl_s
	wheel_fr_ray.target_position.y = -fr_s
	wheel_rl_ray.target_position.y = -rl_s
	wheel_rr_ray.target_position.y = -rr_s
	wheel_fl_ray_up.target_position.y = fl_s
	wheel_fr_ray_up.target_position.y = fr_s
	wheel_rl_ray_up.target_position.y = rl_s
	wheel_rr_ray_up.target_position.y = rr_s

class_name VehicleData extends Node3D

const FL := 0
const FR := 1
const RL := 2
const RR := 3

@onready var chassis : Node3D = $"../Chassis"
@onready var chassis_mesh  : MeshInstance3D = $"../Chassis/Mesh"

@onready var wheels : Array[Node3D] = [$"../WheelFL", $"../WheelFR", $"../WheelRL", $"../WheelRR"]
@onready var axels : Array[Node3D] = [$"../WheelFL/Axel", $"../WheelFR/Axel", $"../WheelRL/Axel", $"../WheelRR/Axel"]
@onready var wheel_meshes : Array[MeshInstance3D] = [$"../WheelFL/Axel/Mesh", $"../WheelFR/Axel/Mesh", $"../WheelRL/Axel/Mesh", $"../WheelRR/Axel/Mesh"]
@onready var wheel_rays : Array[RayCast3D] = [$"../WheelFL/Axel/Ray", $"../WheelFR/Axel/Ray", $"../WheelRL/Axel/Ray", $"../WheelRR/Axel/Ray"]
@onready var wheel_radius : Array[float] = [wheel_rays[0].target_position.y, wheel_rays[1].target_position.y, wheel_rays[2].target_position.y, wheel_rays[3].target_position.y]

@onready var vehicle_rb : RigidBody3D = get_parent()
@onready var vehicle_mass : float = vehicle_rb.mass

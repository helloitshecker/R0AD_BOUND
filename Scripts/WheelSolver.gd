class_name WheelSolver
extends Node3D

@onready var data : VehicleData = $"../VehicleData"

@onready var mesh : MeshInstance3D = $Axel/Mesh
@onready var axel : Node3D = $Axel
@onready var ray : RayCast3D = $Axel/Ray
@onready var rayup : RayCast3D = $Axel/RayUp
@onready var radius : float = mesh.get_aabb().size.y * 0.5

func solve_for_suspension(delta : float) -> void:
	pass

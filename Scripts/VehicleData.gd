class_name VehicleData extends Node3D

const FL := 0
const FR := 1
const RL := 2
const RR := 3

@export_group("Vehicle")
@export var rigidbody : RigidBody3D
@export var chassis : Node3D
@export var chassis_mesh : MeshInstance3D
@export var wheels : Array[Node3D]
@export var wheel_meshes : Array[MeshInstance3D]
@export var wheel_rays : Array[RayCast3D]
@export var wheel_rays_up : Array[RayCast3D]
@export var wheel_axels : Array[Node3D]

@export_group("Suspension")
@export var suspension_rest_length : float = 0.50

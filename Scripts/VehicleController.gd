extends RigidBody3D

@onready var vehicle_data : VehicleData = $VehicleData
@onready var wheels : Array[WheelSolver] = [$WheelFL, $WheelFR, $WheelRL, $WheelRR]

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	for wheel in wheels:
		wheel.solve_for_suspension(delta)
		#apply_force(wheel.ray.global_basis.y * wheel.total_force, global_position - wheel.global_position)

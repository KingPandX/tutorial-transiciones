extends Button

@export_file_path() var scene : String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(transition)


func transition():
	if scene == "": 
		push_warning("No hay una escena seleccionada")
	
	TransitionManager.change_scene(scene)

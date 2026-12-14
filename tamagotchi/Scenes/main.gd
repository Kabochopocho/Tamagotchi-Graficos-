extends Node2D





# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$dinero_Label.text = str(Global.dinero)
	$energy_label.text = str(Global.energia)
	$food_Label.text = str(Global.hambre)
	$happy_Label.text = str(Global.felicidad)
	$NAME_Label2.text = str(Global.nombre)



func _on_dormir_pressed() -> void:
	$ColorRect.visible = true
	await get_tree().create_timer(3).timeout
	$ColorRect.visible = false
	Global.energia += 3

extends Control

func _ready() -> void:
	$"Audio Menu".play()


func _process(delta: float) -> void:
	pass


func _on_butao_sair_pressed() -> void:
	get_tree().quit()


func _on_botão_jogar_pressed() -> void:
	$"Audio Menu".stop()
	get_tree().change_scene_to_file("res://Cenas/main.tscn")

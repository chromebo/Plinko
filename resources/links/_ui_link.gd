class_name UILink
extends Resource

signal main_menu_called


func go_to_main_menu():
	main_menu_called.emit()

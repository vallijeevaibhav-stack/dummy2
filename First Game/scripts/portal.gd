extends Area2D


func _on_body_entered(body):
	print("you enter the new level")
	OS.shell_open("levelmaze.html")

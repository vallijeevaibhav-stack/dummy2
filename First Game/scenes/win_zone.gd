extends Area2D

func _ready() -> void:
	# Connect signal in case it's not auto-connected in the editor
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
	# Make sure only the player can trigger this
	if body.is_in_group("player"):
		if body.can_win:  # check the flag from player.gd
			print("✅ Player won — moving to next level / game")
			# Example: call your autoload to trigger next game
			if Engine.has_singleton("PortalBridge"):
				PortalBridge.goto_other_game({"reason": "win"})
			else:
				# fallback: restart or go to a win screen
				get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
		else:
			print("❌ Player reached goal but not eligible to win (fell wrong)")

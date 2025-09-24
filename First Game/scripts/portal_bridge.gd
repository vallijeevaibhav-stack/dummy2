# portal_bridge.gd
extends Node

# Call to tell the parent shell to switch to the HTML game (or external url)
# message format matches parent handler: { type:'goto', target:'B'|'A'|'external', state: {...}, url:'...' }
func goto_other_game(state: Dictionary = {}):
	var msg = {
		"type": "goto",
		"target": "B",       # B = your HTML game iframe. Use 'A' to go to Godot if parent expects that.
		"state": state
	}
	var js_json = JSON.stringify(msg)
	JavaScriptBridge.eval("parent.postMessage(" + js_json + ", '*')", true)

func goto_external(url: String) -> void:
	var msg = {"type":"goto", "target":"external", "url": url}
	var js_json = JSON.stringify(msg)
	JavaScriptBridge.eval("parent.postMessage(" + js_json + ", '*')", true)

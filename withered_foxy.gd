@tool
extends EditorPlugin

const jump_scream_stream: AudioStream = preload("res://addons/withered_foxy/xscream.ogg")
const jump_frames: SpriteFrames = preload("res://addons/withered_foxy/jumpscare.res")

var jump_timer: float = 0.0
var jump_sprite: AnimatedSprite2D
var jump_scream_player: AudioStreamPlayer

func _process(delta: float) -> void:
	jump_timer += delta
	if jump_timer > 1.0:
		jump_timer = 0.0
		if randi_range(1, 2) == 1:
			do_jumpscare()

func do_jumpscare():
	jump_sprite.position = get_viewport().size / 2
	jump_sprite.scale = Vector2(float(get_viewport().size.y) / 768.0, float(get_viewport().size.y) / 768.0)
	get_tree().root.add_child(jump_scream_player)
	get_tree().root.add_child.call_deferred(jump_sprite)
	jump_scream_player.play()
	jump_sprite.play("jumpscare")
	await jump_sprite.animation_finished
	get_tree().root.remove_child(jump_sprite)
	get_tree().root.remove_child(jump_scream_player)

func _enter_tree() -> void:
	jump_timer = 0.0
	jump_sprite = AnimatedSprite2D.new()
	jump_sprite.sprite_frames = jump_frames
	jump_sprite.z_index = 1983
	jump_scream_player = AudioStreamPlayer.new()
	jump_scream_player.stream = jump_scream_stream

func _exit_tree() -> void:
	jump_sprite.queue_free()
	jump_scream_player.queue_free()
	jump_timer = 0.0

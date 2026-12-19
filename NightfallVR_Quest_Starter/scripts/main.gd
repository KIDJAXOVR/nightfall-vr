extends Node3D

@onready var xr_player: XROrigin3D = $XRPlayer
@onready var camera: XRCamera3D = $XRPlayer/XRCamera3D
@onready var left_hand: XRController3D = $XRPlayer/LeftHand
@onready var right_hand: XRController3D = $XRPlayer/RightHand

var xr_interface: XRInterface
var elapsed := 0.0
var status_label: Label3D

func _ready() -> void:
    _make_test_monster()
    _make_status_label()
    xr_interface = XRServer.find_interface("OpenXR")
    if xr_interface and xr_interface.is_initialized():
        get_viewport().use_xr = true
        status_label.text = "NIGHTFALL VR  |  OPENXR ACTIVE"
    else:
        status_label.text = "NIGHTFALL VR  |  OpenXR not active - run on Quest"

func _process(delta: float) -> void:
    elapsed += delta
    # Simple smooth movement for desktop preview and controller stick testing.
    var move := Vector2.ZERO
    if left_hand:
        move = left_hand.get_vector2("primary")
    if move.length() > 0.15:
        var forward := -camera.global_basis.z
        var right := camera.global_basis.x
        forward.y = 0
        right.y = 0
        var direction := (right.normalized() * move.x + forward.normalized() * move.y)
        xr_player.global_position += direction * delta * 2.2

    if right_hand:
        var turn := right_hand.get_vector2("primary")
        if abs(turn.x) > 0.65:
            xr_player.rotate_y(-turn.x * delta * 1.8)

func _make_test_monster() -> void:
    var mesh := SphereMesh.new()
    mesh.radius = 0.48
    mesh.height = 1.5
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.08, 0.015, 0.02)
    material.emission_enabled = true
    material.emission = Color(0.8, 0.015, 0.01)
    material.emission_energy_multiplier = 1.4
    mesh.material = material
    $Arena/Monster.mesh = mesh

func _make_status_label() -> void:
    status_label = Label3D.new()
    status_label.text = "NIGHTFALL VR"
    status_label.font_size = 48
    status_label.position = Vector3(0, 2.8, -7.5)
    status_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    status_label.modulate = Color(1, 0.12, 0.08)
    add_child(status_label)

let red_enemy_animation: Array[@sprite.Animation] = [
    enemy_idle_animation,
    enemy_run_left_animation,
    enemy_run_right_animation,
    enemy_attack_left_animation,
    enemy_attack_right_animation,
]

let soul_enemy_animation: Array[@sprite.Animation] = [
    enemy_blue_idle_animation,
    enemy_blue_run_left_animation,
    enemy_blue_run_right_animation,
    enemy_blue_attack_left_animation,
    enemy_blue_attack_right_animation,
]

let chain_enemy_animation: Array[@sprite.Animation] = [
    enemy_chain_idle_animation,
    enemy_chain_run_left_animation,
    enemy_chain_run_right_animation,
    enemy_chain_attack_left_animation,
    enemy_chain_attack_right_animation,
]

pub fn get_enemy_animation(kind:EnemyKind) -> Array[@sprite.Animation] {
    match kind {
        Red => red_enemy_animation
        Blue => soul_enemy_animation
        _ => chain_enemy_animation
    }
}

let enemy_idle_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Idle.png",
        3,
        width=124,
        height=124,
    ),
    loop_=true,
    fps=30,
)

// run
let enemy_run_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Run.png",
        5,
        width=124,
        height=124,
    ),
    loop_=true,
    fps=30,
    transform=@math.Transform::flip_x(124),
)

let enemy_run_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Run.png",
        5,
        width=124,
        height=124,
    ),
    loop_=true,
    fps=30,
)


let enemy_attack_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Attack.png",
        5,
        width=124,
        height=124,
    ),
    loop_=true,
    fps=30,
    transform=@math.Transform::flip_x(124),
)

let enemy_attack_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Attack.png",
        5,
        width=124,
        height=124,
    ),
    loop_=true,
    fps=30,
)

// blue
let enemy_blue_idle_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/idle/Soul_idle.png",
        5,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
)

let enemy_blue_run_left_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/move/Soul_move.png",
        8,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
)

let enemy_blue_run_right_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/move/Soul_move.png",
        8,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
    transform=@math.Transform::flip_x(96),
)


let enemy_blue_attack_left_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/attack/Soul_attack.png",
        10,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
)

let enemy_blue_attack_right_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/attack/Soul_attack.png",
        10,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
    transform=@math.Transform::flip_x(96),
)

let enemy_blue_bullet_animation : @sprite.Animation = @sprite.Animation::new(
frames_from_vertical_atlas(
        "src/assets/Enemy/Soul/attack/bullet.png",
        4,
        width=96,
        height=96,
    ),
    loop_=true,
    fps=30,
)



// monster
//
let enemy_chain_idle_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Monster/Idle/Idle.png",
        15,
        width=84,
        height=42,
    ),
    loop_=true,
    fps=45,
)


let enemy_chain_run_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Monster/Run/Run.png",
        4,
        width=84,
        height=42,
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::flip_x(84),
)

let enemy_chain_run_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Monster/Run/Run.png",
        4,
        width=84,
        height=42,
    ),
    loop_=true,
    fps=45,
)


let enemy_chain_attack_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Monster/Attack/Attack.png",
        9,
        width=84,
        height=42,
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::flip_x(84),
)

let enemy_chain_attack_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Enemy/Monster/Attack/Attack.png",
        9,
        width=84,
        height=42,
    ),
    loop_=true,
    fps=45,
)



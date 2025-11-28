
// idle
let player_idle_up_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Idle_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 6 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_idle_down_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Idle_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 2 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_idle_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Idle_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 4 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)


let player_idle_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Idle_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 0)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)



// run
let player_run_up_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Run_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 6 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_run_down_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Run_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 2 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_run_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Run_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 4 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_run_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Run_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 0)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)


let player_attack_up_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Melee_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 6 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_attack_down_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Melee_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 2 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_attack_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Melee_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 4 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_attack_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/Melee_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 0)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

// flip

let player_flip_up_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/FrontFlip_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 6 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_flip_down_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/FrontFlip_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 2 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

let player_flip_left_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/FrontFlip_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 4 * 64)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)


let player_flip_right_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Knight/FrontFlip_Shadowless.png",
        15,
        width=64,
        height=64,
        offset=@math.Vec2D(0, 0)
    ),
    loop_=true,
    fps=45,
    transform=@math.Transform::from_scale(2.0, 2.0)
)



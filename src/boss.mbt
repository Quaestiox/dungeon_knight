const BOSS_ATTACK_INTVAL: Double = 1.5

struct BossState {
    maxhealth : Int 
    mut health : Int 
    mut attack_timer : Double
    mut die: Bool
}

let boss_state: BossState = {
    maxhealth: 1000,
    health: 1000, 
    attack_timer: 1.5,
    die: false
}

let boss_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Boss/boss1.png",
        15,
        width=224,
        height=240,
    ),
    loop_=true,
    fps=40,
)



fn add_boss(pos : @math.Vec2D) -> Unit {
    
    let entity = game_state.boss
    let boss_sprite = @sprite.Sprite::from_animation(boss_animation, 11)


    @sprite.sprites.set(entity, boss_sprite)
    @velocity.velocities.set(entity, @math.Vec2D(0.0, 0.0))
    @position.positions.set(entity, pos)
    @collision.shapes.set(
      entity,
      Rect(size=@math.Vec2D(10, 10), offset=@math.Vec2D(60,172)),
    )
    @collision.collision_layers.set(entity, enemy_collision_layer)
    @collision.colliders.set(
      entity,
      @collision.Collider::new(
        @collision.CollisionMask::new([player_collision_layer]),
     ),
    )
}

fn boss_use_spell() -> Unit {
    let boss_spells = [Spell::DarkSpell1]
    let spell = boss_spells[game_state.rand.int(limit=boss_spells.length())]
    match spell {
        Spell::DarkSpell1 => {
            let times = game_state.rand.int(limit = 3) + 3
            use_darkspell1(times)
        }

    }
}





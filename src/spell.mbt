struct SpellDone{
    mut darkspell1: Bool
}

let spell_done: SpellDone =  {
    darkspell1: false
}

enum Spell {
    DarkSpell1
}

const DARKSPELL1_DAMAGE = 15

let dark_spell1_animation : @sprite.Animation = @sprite.Animation::new(
@sprite.frames_from_atlas(
        "src/assets/Attack/DarkSpell01.png",
        9,
        width=128,
        height=128,
        offset=@math.Vec2D(0, 0)
    ),
    loop_=true,
    fps=28,
    transform=@math.Transform::from_scale(2.0, 2.0)
)

fn use_darkspell1_once(pos : @math.Vec2D) -> Unit {
    let range = @math.Vec2D(256,256)
    let offset =  @math.Vec2D(0,0)

    let sprite = @sprite.Sprite::from_animation(dark_spell1_animation, 15)

    let attack_entity = @entity.Entity::new()

    @sprite.sprites.set(attack_entity, sprite)
    @velocity.velocities.set(attack_entity, @math.Vec2D(0.0, 0.0))
    @position.positions.set(attack_entity, pos)

    @collision.shapes.set(
        attack_entity,
        @collision.CollisionShape::Rect(size=range, offset=offset),
    )
    
    let attack_area = @collision.Area::new(
        @collision.CollisionMask::new([player_collision_layer]),
    )
    
    attack_area.on_enter(fn(hit_entity) {
        match @collision.collision_layers.get(hit_entity){
            Some(layer) => {
                if layer == player_collision_layer {
                    if hit_entity == game_state.player {
                        if not(spell_done.darkspell1){
                            be_attacked(DARKSPELL1_DAMAGE)
                            spell_done.darkspell1 = true
                        } 
                    }
                }
            }
            None => ()
        }
    })
    
    @collision.areas.set(attack_entity, attack_area)
    
    @system.timeout(0.35, fn() {
        attack_entity.destroy()
        spell_done.darkspell1 = false
    })

}

fn use_darkspell1(times: Int) -> Unit {
    for i = 0; i < times; i = i + 1 {
        let pos = @math.Vec2D(game_state.rand.int(limit=(VIEW_WIDTH.to_int()-128)).to_double() + 64, game_state.rand.int(limit=VIEW_HEIGHT.to_int()-128).to_double()+64)
        use_darkspell1_once(pos) 

    }
}

fn spell_system(delta: Double) -> Unit {
    if boss_state.health > 0 {
        if boss_state.attack_timer <= 0.0 {
            boss_use_spell()
            boss_state.attack_timer = BOSS_ATTACK_INTVAL
        } else{
            boss_state.attack_timer -= delta
        }
    }
}

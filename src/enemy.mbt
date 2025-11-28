const ENEMY_GEN_INTVAL = 5.0

const ENEMY_SPEED = 150.0

const ENEMY_DAMAGE = 8

const ENEMY_ATTACK_INTVAL = 3.0

const INVINCIBLE_TIME = 1.0 
const ENEMY_ATTACK_RANGE = 80.0  
const ENEMY_ATTACK_WIDTH = 70.0  

struct Enemy {
    kind: EnemyKind
    max_health: Int
    mut health: Int
    mut attack_time: Double
    mut has_attacked: Bool
    healthbar: @entity.Entity
    mut state: EnemyState
    mut die: Bool
    score: Int
    recover: Int
    speed: Double
}

enum EnemyState {
    Run
    Attack
    Idle
}

enum EnemyKind {
    Red
    Blue
    Chain
} derive(Eq, Hash)

let enemys: Array[@entity.Entity] = []
let enemys_info: Array[Enemy] = []

fn add_enemy(pos : @math.Vec2D) -> Unit {
    let enemy_entity = @entity.Entity::new()
    let enemy_sprite = @sprite.Sprite::from_animation(enemy_run_right_animation, 10)

    let ch_kind = game_state.rand.int(limit=3)
    @sprite.sprites.set(enemy_entity, enemy_sprite)
    @velocity.velocities.set(enemy_entity, @math.Vec2D(10.0, 10.0))
    @position.positions.set(enemy_entity, pos)
    match ch_kind {
        0 => {
            @collision.shapes.set(
                enemy_entity,
                Rect(size=@math.Vec2D(10, 10), offset=@math.Vec2D(15, 15)),
            )
        }
        1 => {
            @collision.shapes.set(
                enemy_entity,
                Rect(size=@math.Vec2D(10, 10), offset=@math.Vec2D(8, 15)),
            )
        }
        _ => {
            @collision.shapes.set(
                enemy_entity,
                Rect(size=@math.Vec2D(10, 10), offset=@math.Vec2D(-5, -25)),
            )
        }

    }
    @collision.collision_layers.set(enemy_entity, enemy_collision_layer)
    @collision.colliders.set(
    enemy_entity,
      @collision.Collider::new(
        @collision.CollisionMask::new([player_collision_layer]),
      ),
    )
    enemys.push(enemy_entity)

    let enemy_healthbar:@entity.Entity = @entity.Entity::new()
    let new_enemy = match ch_kind {
        0 => {
            kind: Red,
            max_health: 200,
            health: 200,
            attack_time: 0.0,
            healthbar: enemy_healthbar,
            has_attacked: false,
            state: EnemyState::Run,
            die: false,
            score: 200,
            recover: 30,
            speed: 150.0
        }
        1 => {
            kind: Blue,
            max_health: 150,
            health: 150,
            attack_time: 0.0,
            healthbar: enemy_healthbar,
            has_attacked: false,
            state: EnemyState::Run,
            die: false,
            score: 250,
            recover: 35,
            speed: 100.0
        }
        _ => {
            kind: Chain,
            max_health: 300,
            health: 300,
            attack_time: 0.0,
            healthbar: enemy_healthbar,
            has_attacked: false,
            state: EnemyState::Run,
            die: false,
            score: 500,
            recover: 50,
            speed: 60.0
        }
    }

    enemys_info.push(new_enemy)
} 
 
 
fn enemy_system(delta:Double) -> Unit { 
    if game_state.enemy_gen_time <= 0 {
        let side = game_state.rand.int(limit=2)
        let pos = if side == 0 {
            @math.Vec2D(0, game_state.rand.int(limit=VIEW_HEIGHT.to_int()).to_double())
        } else {
            @math.Vec2D(VIEW_WIDTH, game_state.rand.int(limit=VIEW_HEIGHT.to_int()).to_double())
        }
        add_enemy(pos)
        game_state.enemy_gen_time = ENEMY_GEN_INTVAL
    } else {
        game_state.enemy_gen_time -= delta
    }

    for i = 0; i < enemys.length(); i = i + 1 {
        match enemys_info[i].state {
            Run => {
                let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
                let enemy_pos = @position.positions.get(enemys[i]).unwrap_or(@math.Vec2D::zero())
                let dir = player_pos.0 - enemy_pos.0
                let vel = dir.normalize().scalar_mul(enemys_info[i].speed)
                if dir.distance() > 20 {
                    @velocity.velocities.set(enemys[i], @velocity.Velocity(vel))
                    if vel[X] >= 0.0 {
                      @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[1])
                    } else {
                      @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[2])

                    }
                } else{
                    @velocity.velocities.set(enemys[i], @velocity.Velocity(@math.Vec2D(0, 0)))
                      @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[0])
                }

                if (enemys_info[i].kind == Red || enemys_info[i].kind == Chain){
                    if enemys_info[i].attack_time <= 0.0{

                        enemys_info[i].state = EnemyState::Attack
                        enemys_info[i].attack_time = ENEMY_ATTACK_INTVAL
                    }else{
                        enemys_info[i].attack_time -= delta
                    }
                }
                if game_state.health <= 0{
                    enemys_info[i].state = EnemyState::Idle
                }
                
            }
            Attack => {
                match enemys_info[i].kind {
                    Red | Chain => {
                        @system.timeout(0.3, fn() {
                                enemys_info[i].state = EnemyState::Run
                            })
                                  let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
                                  let enemy_pos = @position.positions.get(enemys[i]).unwrap_or(@math.Vec2D::zero())
                                  let dir = player_pos.0 - enemy_pos.0
                                  let vel = dir.normalize().scalar_mul(ENEMY_SPEED)
                                  @velocity.velocities.set(enemys[i], @velocity.Velocity(vel))
 
                                  if vel[X] > 0.0 {
                                    @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[3])
                                  } else if vel[X] < 0.0 {
                                    @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[4])
                                  } else{

                                    @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[0])
                                    }

                        if dir.distance() <= 20{
                            @velocity.velocities.set(enemys[i], @velocity.Velocity(@math.Vec2D(0, 0)))
                        }
                                  enemy_attack(enemy_pos, enemys_info[i])
                                  enemys_info[i].attack_time = ENEMY_ATTACK_INTVAL
                        }
                    _ => {
                        @velocity.velocities.set(enemys[i], @velocity.Velocity(@math.Vec2D::zero()))
                        let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
                        let enemy_pos = @position.positions.get(enemys[i]).unwrap_or(@math.Vec2D::zero())
                        let dir = player_pos.0 - enemy_pos.0
                        let vel = dir.normalize().scalar_mul(ENEMY_SPEED)
                        @velocity.velocities.set(enemys[i], @velocity.Velocity(vel))
                        if vel[X] >= 0.0 {
                              @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[3])
                        } else {
                              @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[4])
                        }

                        @system.timeout(0.3, fn() {
                            enemys_info[i].state = EnemyState::Run
                        })

                    }
                }
            }
            Idle => {
                @velocity.velocities.set(enemys[i], @velocity.Velocity(@math.Vec2D::zero()))

              @sprite.play_animation(enemys[i], get_enemy_animation(enemys_info[i].kind)[0])
            }
        }
    }
   
} 


fn enemy_attack(enemy_pos:@position.Position, enemy_info:Enemy) -> Unit{
    if enemy_info.health > 0 && !enemy_info.die {
        match enemy_info.kind {
            Red | Chain=> {
                let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
                let direction = if (player_pos.0[X] < enemy_pos.0[X]) {
                    "left"
                } else { "right" }

                let (range, width, attack_pos, offset) = match enemy_info.kind {
                    _ => {
                        let range = ENEMY_ATTACK_RANGE
                        let width = ENEMY_ATTACK_WIDTH
                        let attack_pos = if direction == "left" {
                            @math.Vec2D(enemy_pos.0[X] - range / 2, enemy_pos.0[Y])
                        } else {
                            @math.Vec2D(enemy_pos.0[X] + range / 2, enemy_pos.0[Y])
                        }
                        let offset = @math.Vec2D(-range / 2, -width / 2)
                        (range, width, attack_pos, offset)
                    }
                }
                
                let attack_size = @math.Vec2D(range, width)

                let attack_entity = @entity.Entity::new()

                @position.positions.set(attack_entity, attack_pos)
                @collision.shapes.set(
                    attack_entity,
                    @collision.CollisionShape::Rect(size=attack_size, offset=offset),
                )
                
                let attack_area = @collision.Area::new(
                    @collision.CollisionMask::new([player_collision_layer]),
                )
                   
                attack_area.on_enter(fn(hit_entity) {
                    match @collision.collision_layers.get(hit_entity){
                            Some(layer) => {
                                if layer == player_collision_layer {
                                    if hit_entity == game_state.player {
                                         if not(game_state.be_attacked) {
                                                let reduce = match enemy_info.kind {
                                                    Red => 8
                                                    _ => 16
                                                }
                                                be_attacked(reduce)
                                                game_state.be_attacked = true
                                            @system.timeout(INVINCIBLE_TIME, fn() { game_state.be_attacked = false })
                                            }
                                    }
                                }
                            }
                            None => ()
                        }
                    })
                  
                   @collision.areas.set(attack_entity, attack_area)
                   
                   @system.timeout(0.3, fn() {
                       attack_entity.destroy()
                   })
            }
            _ => ()
        }
    }
}

fn enemy_shooting_system(delta : Double) -> Unit {
    if game_state.health <= 0 {
        return
    }
    for i, e in enemys {
        let info = enemys_info[i]
        guard info.die == false else { continue }
        
        if info.kind != Blue {
          continue
        }
    guard @position.positions.get(e) is Some(enemy_pos)
    guard @position.positions.get(game_state.player) is Some(player_pos)

    if info.attack_time > 0.0 {
        info.attack_time -= delta
    }

    if info.attack_time <= 0.0 {
        info.attack_time = 2.0 
        info.state = Attack     
  
        shoot_enemy_bullet(enemy_pos.0, player_pos.0)

    }
  }
}

///|
fn shoot_enemy_bullet(
  enemy_pos : @math.Vec2D,
  player_pos : @math.Vec2D,
) -> Unit {
  let bullet_entity = @entity.Entity::new()
    let bullet_sprite = @sprite.Sprite::from_animation(enemy_blue_bullet_animation, 13)


  @sprite.sprites.set(
    bullet_entity,
    bullet_sprite
  )
  @position.positions.set(bullet_entity, enemy_pos)
  let vel = (player_pos - enemy_pos).normalize().scalar_mul(1000.0)
  @velocity.velocities.set(bullet_entity, vel)
  @collision.collision_layers.set(bullet_entity, enemybullet_collision_layer)
  @collision.shapes.set(
    bullet_entity,
    @collision.CollisionShape::Rect(
      size=@math.Vec2D(20.0, 20.0),
      offset=@math.Vec2D(-10.0, -10.0),
    ),
  )
  let area = @collision.Area::new(
    @collision.CollisionMask::new([player_collision_layer]),
  )
  let mut bullet_alive = true
  area.on_enter(fn(hit_entity) {
    guard bullet_alive else { return }

    if hit_entity == game_state.player {
        if not(game_state.be_attacked) {
            game_state.be_attacked = true
            be_attacked(ENEMY_DAMAGE)
        @system.timeout(INVINCIBLE_TIME, fn() { game_state.be_attacked = false })
        }
    }

    bullet_alive = false
    bullet_entity.destroy()
  })
  @collision.areas.set(bullet_entity, area)
}





fn damage_enemy(entity: @entity.Entity, damage: Int) -> Unit{
    if entity == game_state.boss{
        if boss_state.health > 0 {
            boss_state.health -= ATTACK_DAMAGE 
            game_state.score += ATTACK_DAMAGE
            let boss_pos = @position.positions.get(game_state.boss).unwrap_or(@math.Vec2D::zero())
            add_hurt_display(@math.Vec2D(boss_pos.0[X]+64, boss_pos.0[Y]+100), ATTACK_DAMAGE)
        }
    } 
        
    for i = 0; i < enemys.length(); i = i + 1 {
        if enemys[i] == entity{
            enemys_info[i].health -= ATTACK_DAMAGE
            game_state.score += ATTACK_DAMAGE 
            let enemy_pos = @position.positions.get(enemys[i]).unwrap_or(@math.Vec2D::zero())
            add_hurt_display(@math.Vec2D(enemy_pos.0[X], enemy_pos.0[Y]), ATTACK_DAMAGE)
        }
    }
    update_score_display()
}

fn be_attacked(damage: Int)  -> Unit {
    if game_state.health > 0  {
        game_state.health -= damage
        if game_state.health < 0 {
            game_state.health = 0
        }

        let pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
        add_hurt_display(@math.Vec2D(pos.0[X] + 64, pos.0[Y]), damage)
        update_health_display()
    }
}



const RUN_ACC = 3600.0
const MAX_RUN_V = 350.0
const ATTACK_DURATION: Double = 0.35
const ATTACK_RANGE = 80.0  
const ATTACK_WIDTH = 70.0  
const ATTACK_DAMAGE = 30
const FLIP_TIME = 0.3

fn add_player(pos: @math.Vec2D) -> Unit {
  let player_sprite = @sprite.Sprite::from_animation(player_idle_up_animation, 10)

  @sprite.sprites.set(game_state.player, player_sprite)
  @velocity.velocities.set(game_state.player, @math.Vec2D(0.0, 0.0))
  @position.positions.set(game_state.player, pos)
  @collision.shapes.set(
    game_state.player,
    @collision.CollisionShape::Rect(size=@math.Vec2D(32.0, 32.0), offset=@math.Vec2D::zero()),
  )
  @collision.collision_layers.set(game_state.player, player_collision_layer)
  @collision.colliders.set(
    game_state.player,
    @collision.Collider::new(
      @collision.CollisionMask::new([enemy_collision_layer]),
    ),
  )
}

fn player_state_system(delta: Double) -> Unit {
  let velocity = @collision.real_velocities
    .get(game_state.player)
    .unwrap_or(@math.Vec2D::zero())
  let mut new_velocity_x = velocity.0[X]
  let mut new_velocity_y = velocity.0[Y]
  let mut flip_speed = 0.0

  // 处理攻击状态计时
  if game_state.player_state is Attack {
    game_state.attack_timer -= delta
    if game_state.attack_timer <= 0.0 {
      game_state.player_state = Idle
      game_state.has_attacked = false
    }
  }

  // 处理翻转状态
  if game_state.player_state is Flip {
    flip_speed = 200.0
    game_state.flip_timer -= delta
    if game_state.flip_timer <= 0.0 {
      game_state.player_state = Idle
      game_state.has_attacked = false
    }
  }

  // 接受输入（翻转状态下也能移动）
  if !(game_state.player_state is Attack) {
    // 翻转攻击
    if @inputs.is_just_pressed(@inputs.Space) && !(game_state.player_state is Flip) {
      game_state.player_state = Flip
      game_state.flip_timer = FLIP_TIME
      game_state.has_attacked = true
    }
    // 普通攻击
    else if @inputs.is_just_pressed(@inputs.KeyA) && !(game_state.player_state is Flip) {
      game_state.player_state = Attack
      game_state.attack_timer = ATTACK_DURATION
      game_state.has_attacked = false
      new_velocity_x = 0.0
      new_velocity_y = 0.0
    }
    // 移动输入 - 翻转状态下也能移动！
    else if @inputs.is_pressed(@inputs.ArrowLeft) {
      new_velocity_y = 0.0
      new_velocity_x -= RUN_ACC * delta + flip_speed
      if new_velocity_x < -MAX_RUN_V - flip_speed {
        new_velocity_x = -MAX_RUN_V - flip_speed
      }
      game_state.direction = Direction::Left
      if !(game_state.player_state is Flip) {
        game_state.player_state = Run
      }
    } else if @inputs.is_pressed(@inputs.ArrowRight) {
      new_velocity_y = 0.0
      new_velocity_x += RUN_ACC * delta + flip_speed
      if new_velocity_x > MAX_RUN_V + flip_speed {
        new_velocity_x = MAX_RUN_V + flip_speed
      }
      game_state.direction = Direction::Right
      if !(game_state.player_state is Flip) {
        game_state.player_state = Run
      }
    } else if @inputs.is_pressed(@inputs.ArrowUp) {
      new_velocity_x = 0.0
      new_velocity_y -= RUN_ACC * delta + flip_speed
      if new_velocity_y < -MAX_RUN_V - flip_speed {
        new_velocity_y = -MAX_RUN_V - flip_speed
      }
      game_state.direction = Direction::Up
      if !(game_state.player_state is Flip) {
        game_state.player_state = Run
      }
    } else if @inputs.is_pressed(@inputs.ArrowDown) {
      new_velocity_x = 0.0
      new_velocity_y += RUN_ACC * delta + flip_speed
      if new_velocity_y > MAX_RUN_V + flip_speed {
        new_velocity_y = MAX_RUN_V + flip_speed
      }
      game_state.direction = Direction::Down
      if !(game_state.player_state is Flip) {
        game_state.player_state = Run
      }
    } else {
      // 没有输入时，如果不是翻转状态就停止
      if !(game_state.player_state is Flip) {
        new_velocity_x = 0.0
        new_velocity_y = 0.0
        if game_state.player_state is Run {
          game_state.player_state = Idle
        }
      }
    }
  }
  // 更新动画
  match game_state.player_state {
    Idle => {
      match game_state.direction {
        Up => @sprite.play_animation(game_state.player, player_idle_up_animation)
        Down => @sprite.play_animation(game_state.player, player_idle_down_animation)
        Left => @sprite.play_animation(game_state.player, player_idle_left_animation)
        Right => @sprite.play_animation(game_state.player, player_idle_right_animation)
      }
    }
    Run => {
      match game_state.direction {
        Up => @sprite.play_animation(game_state.player, player_run_up_animation)
        Down => @sprite.play_animation(game_state.player, player_run_down_animation)
        Left => @sprite.play_animation(game_state.player, player_run_left_animation)
        Right => @sprite.play_animation(game_state.player, player_run_right_animation)
      }
    }
    Attack => {
      match game_state.direction {
        Up => @sprite.play_animation(game_state.player, player_attack_up_animation)
        Down => @sprite.play_animation(game_state.player, player_attack_down_animation)
        Left => @sprite.play_animation(game_state.player, player_attack_left_animation)
        Right => @sprite.play_animation(game_state.player, player_attack_right_animation)
      }
    }
    Flip => {
      match game_state.direction {
        Up => @sprite.play_animation(game_state.player, player_flip_up_animation)
        Down => @sprite.play_animation(game_state.player, player_flip_down_animation)
        Left => @sprite.play_animation(game_state.player, player_flip_left_animation)
        Right => @sprite.play_animation(game_state.player, player_flip_right_animation)
      }
    }
  }

  @velocity.velocities[game_state.player] = @math.Vec2D(new_velocity_x, new_velocity_y)
}

fn attack_system(_delta: Double) -> Unit {
  // 只在攻击状态且尚未创建攻击区域时执行
  if game_state.player_state is Attack && !game_state.has_attacked {
    game_state.has_attacked = true
    
    let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
    let attack_pos = match game_state.direction {
      Direction::Up => @math.Vec2D(player_pos.0[X], player_pos.0[Y] - ATTACK_RANGE / 2)
      Direction::Down => @math.Vec2D(player_pos.0[X], player_pos.0[Y] + ATTACK_RANGE / 2)
      Direction::Left => @math.Vec2D(player_pos.0[X] - ATTACK_RANGE / 2, player_pos.0[Y])
      Direction::Right => @math.Vec2D(player_pos.0[X] + ATTACK_RANGE / 2, player_pos.0[Y])
    }
    
    let (attack_size, offset) = match game_state.direction {
      Direction::Up | Direction::Down => 
        (@math.Vec2D(ATTACK_WIDTH, ATTACK_RANGE), @math.Vec2D(-ATTACK_WIDTH / 2, -ATTACK_RANGE / 2))
      Direction::Left | Direction::Right => 
        (@math.Vec2D(ATTACK_RANGE, ATTACK_WIDTH), @math.Vec2D(-ATTACK_RANGE / 2, -ATTACK_WIDTH / 2))
    }
    
    let attack_entity = @entity.Entity::new()
    @position.positions.set(attack_entity, attack_pos)
    @collision.shapes.set(
      attack_entity,
      @collision.CollisionShape::Rect(size=attack_size, offset=offset),
    )
    
    let mut hit_enemies =[]    
    
    let attack_area = @collision.Area::new(
      @collision.CollisionMask::new([enemy_collision_layer]),
    )
    
    attack_area.on_enter(fn(hit_entity) {
        match @collision.collision_layers.get(hit_entity){
            Some(layer) => {
                if layer == enemy_collision_layer {
                    if not(hit_enemies.contains(hit_entity)) {
                        hit_enemies = hit_enemies + [hit_entity]
                        damage_enemy(hit_entity, ATTACK_DAMAGE)
                    }
                }
            }
            None => ()
        }
    })


    @collision.areas.set(attack_entity, attack_area)
    
    // 攻击区域持续时间后销毁
    @system.timeout(ATTACK_DURATION, fn() {
      attack_entity.destroy()
    })
  }
}

fn flip_attack_system(_delta: Double) -> Unit {
  // 处理翻转攻击的伤害检测
  if game_state.player_state is Flip && game_state.has_attacked {
    let player_pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
    let flip_range = 60.0
    let flip_width = 50.0
    
    let flip_pos = match game_state.direction {
      Direction::Up => @math.Vec2D(player_pos.0[X], player_pos.0[Y] - flip_range / 2)
      Direction::Down => @math.Vec2D(player_pos.0[X], player_pos.0[Y] + flip_range / 2)
      Direction::Left => @math.Vec2D(player_pos.0[X] - flip_range / 2, player_pos.0[Y])
      Direction::Right => @math.Vec2D(player_pos.0[X] + flip_range / 2, player_pos.0[Y])
    }
    
    let (flip_size, offset) = match game_state.direction {
      Direction::Up | Direction::Down => 
        (@math.Vec2D(flip_width, flip_range), @math.Vec2D(-flip_width / 2, -flip_range / 2))
      Direction::Left | Direction::Right => 
        (@math.Vec2D(flip_range, flip_width), @math.Vec2D(-flip_range / 2, -flip_width / 2))
    }
    
    let flip_attack_entity = @entity.Entity::new()
    @position.positions.set(flip_attack_entity, flip_pos)
    @collision.shapes.set(
      flip_attack_entity,
      @collision.CollisionShape::Rect(size=flip_size, offset=offset),
    )
    
    let mut hit_enemies = []  
    
    let flip_area = @collision.Area::new(
      @collision.CollisionMask::new([enemy_collision_layer]),
    )
    
    flip_area.on_enter(fn(hit_entity) {
        match @collision.collision_layers.get(hit_entity){
            Some(layer) => {
                if layer == enemy_collision_layer {
                    if not(hit_enemies.contains(hit_entity)) {
                        hit_enemies = hit_enemies + [hit_entity]
                        damage_enemy(hit_entity, ATTACK_DAMAGE)
                    }
                }
            }
            None => ()
        }
    })

    @collision.areas.set(flip_attack_entity, flip_area)
    
    @system.timeout(FLIP_TIME, fn() {
      flip_attack_entity.destroy()
    })
    
    game_state.has_attacked = false  // 防止重复创建
  }
}


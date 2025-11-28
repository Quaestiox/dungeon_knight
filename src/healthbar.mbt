let player_healthbar: @entity.Entity = @entity.Entity::new()
let boss_healthbar:@entity.Entity = @entity.Entity::new()


fn health_state_system(_delta: Double) -> Unit{
    let pos = @position.positions
        .get(game_state.player)
        .unwrap_or(@math.Vec2D::zero())
    @position.positions.set(player_healthbar, @math.Vec2D(pos.0[X]+32, pos.0[Y]))

    let show_health = game_state.health / 10
    let player_hp = if show_health > 0 {
        9.0 * (10 - show_health.to_double())
    } else if show_health <= 0 && game_state.health > 0 {
        72
    } else{
        81
    }

    let new_player_sprite = @sprite.Sprite::from_animation(
      @sprite.Animation::single_frame(
      "src/assets/Healthbar/Healthbar.png",
        @math.Vec2D(43.0, 9.0),
        offset = @math.Vec2D(43 * 2, player_hp),
          transform=@math.Transform::from_scale(1.5, 1.5)
      ),
      20,

    )
    @sprite.sprites.set(player_healthbar, new_player_sprite)

    let boss_pos = @position.positions
        .get(game_state.boss)
        .unwrap_or(@math.Vec2D::zero())
    @position.positions.set(boss_healthbar, @math.Vec2D(boss_pos.0[X]+80, boss_pos.0[Y]))
    let boss_show_health = boss_state.health / 100
    let boss_hp = if boss_show_health > 0 {
        9.0 * (10 - boss_show_health.to_double())
    } else if boss_show_health <= 0 && boss_state.health > 0{
        72
    } else{
        81
    }
    let new_boss_sprite = @sprite.Sprite::from_animation(
      @sprite.Animation::single_frame(
      "src/assets/Healthbar/Healthbar.png",
        @math.Vec2D(43.0, 9.0),
        offset = @math.Vec2D(43 * 1, boss_hp),
          transform=@math.Transform::from_scale(1.5, 1.5)
      ),
      20,

    )
    @sprite.sprites.set(boss_healthbar, new_boss_sprite)


    for i = 0; i < enemys.length(); i = i + 1{
        let cur_enemy = enemys[i]
        let cur_enemy_info = enemys_info[i]
        let enemy_pos = @position.positions
            .get(cur_enemy)
            .unwrap_or(@math.Vec2D::zero())
        let enemy_show_health = cur_enemy_info.health / (cur_enemy_info.max_health / 10)
        let enemy_hp = if enemy_show_health > 0 {
            9.0 * (10 - enemy_show_health.to_double())
        } else if enemy_show_health <= 0 && cur_enemy_info.health > 0{
            72
        } else{
            81
        }
        let new_enemy_sprite= match cur_enemy_info.kind {
            Red => {

                @position.positions.set(cur_enemy_info.healthbar, @math.Vec2D(enemy_pos.0[X]+25, enemy_pos.0[Y]+28))
                @sprite.Sprite::from_animation(
                  @sprite.Animation::single_frame(
                  "src/assets/Healthbar/Healthbar.png",
                    @math.Vec2D(43.0, 9.0),
                    offset = @math.Vec2D(43 * 1, enemy_hp),
                      transform=@math.Transform::from_scale(1.5, 1.5)
                  ),
                  20,

                )
            }
          Blue => {
                @position.positions.set(cur_enemy_info.healthbar, @math.Vec2D(enemy_pos.0[X]+25, enemy_pos.0[Y]+20))
                @sprite.Sprite::from_animation(
                  @sprite.Animation::single_frame(
                  "src/assets/Healthbar/Healthbar.png",
                    @math.Vec2D(43.0, 9.0),
                    offset = @math.Vec2D(43 * 1, enemy_hp),
                      transform=@math.Transform::from_scale(1.5, 1.5)
                  ),
                  20,

                )
            }
        _ => {
                @position.positions.set(cur_enemy_info.healthbar, @math.Vec2D(enemy_pos.0[X]+15, enemy_pos.0[Y]+0))
                @sprite.Sprite::from_animation(
                  @sprite.Animation::single_frame(
                  "src/assets/Healthbar/Healthbar.png",
                    @math.Vec2D(43.0, 9.0),
                    offset = @math.Vec2D(43 * 1, enemy_hp),
                      transform=@math.Transform::from_scale(1.5, 1.5)
                  ),
                  20,
                )
            }
        }
        @sprite.sprites.set(cur_enemy_info.healthbar, new_enemy_sprite)


    }
}

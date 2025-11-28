fn add_result_box() -> Unit {
  let box = @entity.Entity::new()
  @position.positions.set(
    box,
    @math.Vec2D(VIEW_WIDTH / 2.0 - 48, VIEW_HEIGHT / 2.0 - 32),
  )
  let text = @sprite.Sprite::from_text(game_state.result_box, @ui.UI_ZINDEX)
  @ui.uis.set(box, @ui.Ui::new())
  @sprite.sprites.set(box, text)
}

///|
fn add_score_box() -> Unit {
  let box = @entity.Entity::new()
  @position.positions.set(box, @math.Vec2D( 16, 16))
  let text = @sprite.Sprite::from_text(game_state.score_box, @ui.UI_ZINDEX)
  @sprite.sprites.set(box, text)
  @ui.uis.set(box, @ui.Ui::new())
}

fn add_hp_box() -> Unit {
  let box = @entity.Entity::new()
  @position.positions.set(box, @math.Vec2D( 16, 50))
  let text = @sprite.Sprite::from_text(game_state.health_box, @ui.UI_ZINDEX)
  @sprite.sprites.set(box, text)
  @ui.uis.set(box, @ui.Ui::new())
}

fn add_hurt_display(pos: @math.Vec2D, damage: Int) -> Unit {
  let box = @entity.Entity::new()
  @position.positions.set(box, pos)
  let text_info = @sprite.Text::new(
        "-" + damage.to_string(),
        font="12px ThaleahFat",
        color="red",
    )

  @velocity.velocities.set(box, @math.Vec2D(0.0, 100))
  let text = @sprite.Sprite::from_text(text_info, @ui.UI_ZINDEX)
  @sprite.sprites.set(box, text)
  @ui.uis.set(box, @ui.Ui::new())
    @system.timeout(0.8, fn ()-> Unit{
        box.destroy()
    })

}
fn add_recover_display(damage: Int) -> Unit {
  let box = @entity.Entity::new()
    let pos = @position.positions.get(game_state.player).unwrap_or(@math.Vec2D::zero())
  @position.positions.set(box, @math.Vec2D(pos.0[X] + 64, pos.0[Y]))
  let text_info = @sprite.Text::new(
        "+" + damage.to_string(),
        font="12px ThaleahFat",
        color="green",
    )

  @velocity.velocities.set(box, @math.Vec2D(0.0, 100))
  let text = @sprite.Sprite::from_text(text_info, @ui.UI_ZINDEX)
  @sprite.sprites.set(box, text)
  @ui.uis.set(box, @ui.Ui::new())
    @system.timeout(0.8, fn ()-> Unit{
        box.destroy()
    })

}

fn update_health_display() -> Unit {
    if game_state.health > 100 {
        game_state.health = 100
    }
    game_state.health_box.content = "HP: " + game_state.health.to_string()
}

fn update_score_display() -> Unit {
    guard game_state.health >= 0 else {return}
    game_state.score_box.content = "Score: " + game_state.score.to_string()
}



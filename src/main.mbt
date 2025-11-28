
const VIEW_WIDTH: Double = 640.0

const VIEW_HEIGHT: Double = 790.0

///|
fn main {
    @system.App::new()
    .with_canvas_width(VIEW_WIDTH)
    .with_canvas_height(VIEW_HEIGHT)
    .with_fps(60)
    .add_plugin(@plugins.default_plugin)
    .add_system(game_start, schedule=Startup)
    .add_system(player_state_system)
    .add_system(health_state_system)
    .add_system(attack_system)
    .add_system(flag_system)
    .add_system(spell_system)
    .add_system(enemy_system)
    .add_system(destroy_system)
    .add_system(enemy_shooting_system)
    .run()
}



fn game_start(_delta:Double) -> Unit {
    add_background(@math.Vec2D(VIEW_WIDTH, VIEW_HEIGHT))
    add_boss(@math.Vec2D(170, 20))
    add_player(@math.Vec2D(200, 700))
    add_result_box()
    add_score_box()
    add_hp_box()
}

fn add_background(size : @math.Vec2D) -> Unit {
    for i = 0.0; i < VIEW_HEIGHT; i = i + 32.0 {
        for j = 0.0; j < VIEW_WIDTH; j = j + 32.0{
            add_floor(@math.Vec2D(j, i))
        }
    }
}

fn add_floor(pos : @math.Vec2D) -> Unit {
  let sprite = @sprite.Sprite::from_animation(
    @sprite.Animation::single_frame(
"src/assets/Background/Floor.png",
      @math.Vec2D(32.0, 32.0),
      offset = @math.Vec2D(32, 32 * 3),
    ),
    0,
  )
  let floor = @entity.Entity::new()
  @sprite.sprites.set(floor, sprite)
  @position.positions.set(floor, pos)
}



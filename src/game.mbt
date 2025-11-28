enum Direction {
    Up
    Down
    Left
    Right
} derive(Eq)

enum PlayerState {
    Idle
    Attack
    Flip
    Run
} derive(Show)

struct GameState {
    player : @entity.Entity
    boss: @entity.Entity
    mut player_state : PlayerState
    mut direction : Direction
    mut score : Int
    result_box : @sprite.Text
    score_box : @sprite.Text
    health_box : @sprite.Text
    max_health:Int 
    mut health :Int 
    mut attack_timer : Double
    mut has_attacked: Bool
    rand: @random.Rand
    mut be_attacked: Bool
    mut enemy_gen_time: Double
    mut flip_timer: Double
}
let rand: @random.Rand = @random.Rand::chacha8(seed=[28, 28, 28, 28, 5, 86, 77, 87,
                          9, 10, 11, 12, 13, 20, 25, 28,
                          17, 18, 19, 20, 21, 22, 23, 34,
                          25, 26, 27, 28, 29, 10, 31, 12])
let game_state : GameState = {
    player: @entity.Entity::new(),
    boss: @entity.Entity::new(),
    player_state: PlayerState::Idle,
    score: 0,
    result_box: @sprite.Text::new("", font="24px ThaleahFat"),
    score_box: @sprite.Text::new(
        "Score: 0",
        font="20px ThaleahFat",
        color="white",
    ),
    health_box: @sprite.Text::new("HP: 100", font="20px ThaleahFat", color="green"),
    direction: Direction::Up,
    max_health: 100,
    health: 100,
    attack_timer: 0.0,
    has_attacked: false,
    rand: rand,
    be_attacked: false,
    enemy_gen_time: 0.0,
    flip_timer: 0.0
}

enum GameResult {
  Win
  GameOver
}

fn set_game_result(result : GameResult) -> Unit {
  match result {
    GameResult::Win => {
      game_state.result_box.content = "You Win! Score: " + game_state.score.to_string() 
        
      game_state.result_box.color = "green"
    }
    GameResult::GameOver => {
      game_state.result_box.content = "Game Over!"
      game_state.result_box.color = "red"
    }
  }
}

fn flag_system(_delta: Double) -> Unit {
    if boss_state.health <= 0 {
        set_game_result(GameResult::Win)
    } else if game_state.health <= 0{
        set_game_result(GameResult::GameOver)
    } else {}
}

fn destroy_system(_delta: Double) -> Unit {
    if boss_state.health <= 0 {
        game_state.boss.destroy()
        boss_healthbar.destroy()
        if not(boss_state.die){
            game_state.score += 1000
            update_score_display()
            boss_state.die = true
        }

        for i = 0; i < enemys.length(); i = i + 1 {
            enemys[i].destroy()
            enemys_info[i].healthbar.destroy()
            enemys_info[i].die = true
        }
    }
    for i = 0; i < enemys.length(); i = i + 1 {
        if enemys_info[i].health <= 0 && not(enemys_info[i].die){
            enemys[i].destroy()
            enemys_info[i].healthbar.destroy()
            enemys_info[i].die = true
            game_state.score += 200
            game_state.health += enemys_info[i].recover
            add_recover_display(enemys_info[i].recover)
            update_score_display()
            update_health_display()
        }
    }
    if game_state.health <= 0{
        game_state.player.destroy()
        player_healthbar.destroy() 
    }
}




pub fn frames_from_vertical_atlas(
  sprite_path : String,
  frame_count : Int,
  width~ : Double,
  height~ : Double,
  offset? : @math.Vec2D = @math.Vec2D(0, 0),
  space_y? : Double = 0.0,
) -> Array[@sprite.AnimationFrame] {
  let frames = []
  for i in 0..<frame_count {
    let y = offset[Y] + i.to_double() * (height + space_y)
    frames.push(@sprite.AnimationFrame::{
      sprite_path:sprite_path,
      size: @math.Vec2D(width, height),
      offset: offset.update(Y, y),
    })
  }
  frames
}

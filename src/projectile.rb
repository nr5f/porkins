class Projectile
  WIDTH = 6 * 3
  HEIGHT = 6 * 3
  SPEED = 12

  # At 60 FPS the fastest ship fires every 16 frames. The laser lasts 1.82 seconds.
  LASER_TRACKS = 8
  LASER_PATH = File.expand_path("../assets/laser.ogg", __dir__)

  def self.play_laser
    @sounds ||= Array.new(LASER_TRACKS)
    @next_track ||= 0
    sound = @sounds[@next_track] ||= Audio.new(LASER_PATH)
    @next_track = (@next_track + 1) % LASER_TRACKS
    sound.play
  end

  def initialize(x, y, rotate)
    Projectile.play_laser
    @sprite = Sprite.new(
      File.join(File.dirname(__FILE__), "..", "assets", "projectile.png"),
      x: x,
      y: y,
      width: WIDTH,
      height: HEIGHT,
      rotate: rotate
    )

    @x_velocity = Math.sin(@sprite.rotate * Math::PI / 180) * SPEED
    @y_velocity = -Math.cos(@sprite.rotate * Math::PI / 180) * SPEED
  end

  def move
    @sprite.x += @x_velocity
    @sprite.y += @y_velocity
  end

  def center_x
    @sprite.x + (@sprite.width / 2.0)
  end

  def center_y
    @sprite.y + (@sprite.height / 2.0)
  end

  def collision_radius
    [@sprite.width, @sprite.height].min / 2.0
  end

  def offscreen?
    @sprite.x > Window.width || @sprite.x + @sprite.width < 0 ||
      @sprite.y > Window.height || @sprite.y + @sprite.height < 0
  end

  def remove
    @sprite.remove
  end
end

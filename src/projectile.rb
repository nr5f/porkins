class Projectile
  WIDTH = 6 * 3
  HEIGHT = 6 * 3
  SPEED = 12

  def initialize(x, y, rotate)
    @sound = Audio.new(File.join(File.dirname(__FILE__), "..", "assets", "laser.ogg"))
    @sound.play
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

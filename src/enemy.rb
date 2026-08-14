class Enemy
  WIDTH = 58
  HEIGHT = 61
  SPEEDS = (1..4).to_a
  ROTATIONS = (-2..2).to_a

  def initialize
    scale = 0.5 + (rand * 1.5)
    speed = SPEEDS.sample
    @rotation = ROTATIONS.sample
    @sprite = Sprite.new(
      #"../assets/asteroid.png",
      File.join(File.dirname(__FILE__), "..", "assets", "asteroid.png"),
      x: rand(Window.width),
      y: rand(Window.height),
      width: WIDTH * scale,
      height: HEIGHT * scale,
      rotate: rand(360)
    )

    @x_velocity = Math.sin(@sprite.rotate * Math::PI / 180) * speed
    @y_velocity = -Math.cos(@sprite.rotate * Math::PI / 180) * speed
  end

  def move
    @sprite.rotate += @rotation
    @sprite.x += @x_velocity
    @sprite.y += @y_velocity

    if @sprite.x > Window.width + @sprite.width
      @sprite.x = -@sprite.width
    elsif @sprite.x < -@sprite.width
      @sprite.x = Window.width + @sprite.width
    end

    if @sprite.y > Window.height + @sprite.height
      @sprite.y = -@sprite.height
    elsif @sprite.y < -@sprite.height
      @sprite.y = Window.height + @sprite.height
    end
  end

  def center_x
    @sprite.x + (@sprite.width / 2.0)
  end

  def center_y
    @sprite.y + (@sprite.height / 2.0)
  end

  def collision_radius
    [@sprite.width, @sprite.height].min * 0.45
  end

  def collides_with?(object)
    x_distance = center_x - object.center_x
    y_distance = center_y - object.center_y
    collision_distance = collision_radius + object.collision_radius

    (x_distance * x_distance) + (y_distance * y_distance) < collision_distance * collision_distance
  end

  def remove
    @sprite.remove
  end
end

class GameScreen
  MAX_ENEMIES = 8

  def initialize(player)
    @music = Audio.new(
      File.join(File.dirname(__FILE__), "..", "assets", "tie_fighter_attack.ogg"),
      loop: true
    )
    @music.volume = 0.25
    @music.play
    @stars = Array.new(100).map { Star.new }
    @player = Player.new(player.image, player.type, player.x, player.y, player.speed, player.fire_rate)
    @player.animate_slow
    @enemies = []
    @score = 0
    @score_text = Text.new("Score: 0", size: 20, x: 10, y: 10, z: 3)
    @game_over = false
  end

  def update
    if Window.frames % 2 == 0
      @stars.each { |star| star.move }
    end

    return if @game_over

    if Window.frames % 120 == 0 && @enemies.size < MAX_ENEMIES
      @enemies.push(Enemy.new)
    end

    @enemies.each { |enemy| enemy.move }
    @player.move
    @player.slow_down
    handle_collisions
    @music.resume
  end

  def rotate_player(direction)
    return if @game_over

    @player.rotate(direction)
  end
  
  def accelerate_player(direction)
    return if @game_over

    @player.accelerate(direction)
  end
  
  def stop_accelerating_player
    return if @game_over

    @player.stop_accelerating
  end

  def player_fire_projectile
    return if @game_over

    @player.fire_projectile
  end

  def game_over?
    @game_over
  end

  private

  def handle_collisions
    handle_projectile_collisions
    handle_player_collision
  end

  def handle_projectile_collisions
    @player.projectiles.dup.each do |projectile|
      enemy = @enemies.find { |candidate| candidate.collides_with?(projectile) }
      next unless enemy

      @player.remove_projectile(projectile)
      enemy.remove
      @enemies.delete(enemy)
      @score += 100
      @score_text.content = "Score: #{@score}"
    end
  end

  def handle_player_collision
    enemy = @enemies.find { |candidate| candidate.collides_with?(@player) }
    return unless enemy

    enemy.remove
    @enemies.delete(enemy)
    @player.remove
    @music.stop
    @game_over = true

    Text.new("GAME OVER", size: 64, x: :center, y: 220, z: 3)
    Text.new("Press Space to Restart", size: 24, x: :center, y: 310, z: 3)
  end
end

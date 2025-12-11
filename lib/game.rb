require "gosu"

class RubyArcade::Game < Gosu::Window
  DEFAULT_WIDTH = 1280
  DEFAULT_HEIGHT = 720

  def self.run(opts = {})
    new(opts).show
  end

  def initialize(opts)
    @window_width = opts[:width] || DEFAULT_WIDTH
    @window_height = opts[:height] || DEFAULT_HEIGHT
    super(@window_width, @window_height)

    @stage = stages.first.new self
    @state = {}

    # do something with opts
  end

  def update
    @stage.update
  end

  def draw
    @stage.draw
  end
end

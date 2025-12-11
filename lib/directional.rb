module RubyArcade::Directional
  COMPASS_ROSE = {
    north: {x: 0, y: 1},
    north_east: {x: 1, y: 1},
    east: {x: 1, y: 0},
    south_east: {x: 1, y: -1},
    south: {x: 0, y: -1},
    south_west: {x: -1, y: -1},
    west: {x: -1, y: 0},
    north_west: {x: -1, y: 1}
  }.freeze

  def self.north = COMPASS_ROSE[:north]

  def self.north_east = COMPASS_ROSE[:north_east]

  def self.east = COMPASS_ROSE[:east]

  def self.south_east = COMPASS_ROSE[:south_east]

  def self.south = COMPASS_ROSE[:south]

  def self.south_west = COMPASS_ROSE[:south_west]

  def self.west = COMPASS_ROSE[:west]

  def self.north_west = COMPASS_ROSE[:north_west]

  def self.direction(vector)
    COMPASS_ROSE.invert[vector]
  end

  def self.opposite(dir)
    {
      north: :south,
      north_east: :south_west,
      east: :west,
      south_east: :north_west,
      south: :north,
      south_west: :north_east,
      west: :east,
      north_west: :south_east
    }[dir]
  end

  def move(x, y, v)
    if v.is_a?(Symbol)
      return nil unless COMPASS_ROSE.key? v

      new_x = x + COMPASS_ROSE[v][:x]
      new_y = y + COMPASS_ROSE[v][:y]
    else
      new_x = x + v[:x]
      new_y = y + v[:y]
    end

    return nil if out_of_bounds?(new_x, new_y)

    @state[new_y][new_x] if @state[new_y]
  end

  def neighbors(x, y)
    {
      north: move(x, y, :north),
      north_east: move(x, y, :north_east),
      east: move(x, y, :east),
      south_east: move(x, y, :south_east),
      south: move(x, y, :south),
      south_west: move(x, y, :south_west),
      west: move(x, y, :west),
      north_west: move(x, y, :north_west)
    }
  end

  def orthogonal_neighbors(x, y)
    {
      north: move(x, y, :north),
      east: move(x, y, :east),
      south: move(x, y, :south),
      west: move(x, y, :west)
    }
  end

  def diagonal_neighbors(x, y)
    {
      north_east: move(x, y, :north_east),
      south_east: move(x, y, :south_east),
      south_west: move(x, y, :south_west),
      north_west: move(x, y, :north_west)
    }
  end
end

class RubyArcade::CellMap
  include Enumerable
  include RubyArcade::Directional

  # self.move would return the coords without cell
  #   because it's independant of any data in the state
  #   like an instance of cell_map is

  def initialize(width, height, &block)
    @width = width
    @height = height
    @state = []

    @height.times do |y|
      row = []

      @width.times do |x|
        row << if block
          yield(x, y)
        end
      end

      @state << row
    end
  end

  def each
    @state.each_with_index do |row, y|
      row.each_with_index do |cell, x|
        yield cell, x, y
      end
    end
  end

  def random_cell
    col = rand(0...@width)
    row = rand(0...@height)
    @state[row][col]
  end

  def at(x:, y:)
    @state[y][x]
  end

  def out_of_bounds?(x:, y:)
    x.negative? || y.negative? || x >= @width || y >= @height
  end
end

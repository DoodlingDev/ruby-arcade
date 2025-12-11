require_relative "test_helper"

class RubyArcade::CellMapTest < Minitest::Test
  def test_defines_an_each_method
    assert RubyArcade::CellMap.new(10, 10).respond_to?(:each)
  end

  def test_each_iterates_straight_through_all_cells
    subject = RubyArcade::CellMap.new(3, 3) { |x, y| "x#{x}y#{y}" }
    order = %w[x0y0 x1y0 x2y0 x0y1 x1y1 x2y1 x0y2 x1y2 x2y2]

    counter = 0
    subject.each do |cell, x, y|
      assert_equal order[counter], cell
      assert_equal cell, "x#{x}y#{y}"
      counter += 1
    end
  end

  def test_at_returns_cell_of_given_coordinates
    subject = RubyArcade::CellMap.new(3, 3) { |x, y| "x#{x}y#{y}" }

    assert_equal "x0y0", subject.at(x: 0, y: 0)
    assert_equal "x1y2", subject.at(x: 1, y: 2)
    assert_equal "x2y1", subject.at(x: 2, y: 1)
  end

  def test_out_of_bounds_returns_true_when_outside_map_boundary
    subject = RubyArcade::CellMap.new(5, 5) { |x, y| "x#{x}y#{y}" }

    assert subject.out_of_bounds?(x: -1, y: 0)
    assert subject.out_of_bounds?(x: 0, y: -1)
    assert subject.out_of_bounds?(x: 5, y: 3)
    assert subject.out_of_bounds?(x: 3, y: 5)
  end

  def test_out_of_bounds_returns_false_when_outside_map_boundary
    subject = RubyArcade::CellMap.new(5, 5) { |x, y| "x#{x}y#{y}" }

    assert_equal false, subject.out_of_bounds?(x: 3, y: 2)
    assert_equal false, subject.out_of_bounds?(x: 1, y: 1)
    assert_equal false, subject.out_of_bounds?(x: 0, y: 4)
  end
end

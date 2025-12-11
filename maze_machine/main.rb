require_relative "../lib/arcade"
require_relative "stages/backtracking"
require_relative "stages/loading"

class MazeMachine < RubyArcade::Game
  def stages = [
    Loading,
    Backtracking
  ]
end

MazeMachine.run

# frozen_string_literal: true

require_relative 'shot'

class Frame
  def initialize(shots)
    @shots = shots
  end

  def shots
    @shots
  end

  def strike?
    shots.first.strike_mark?
  end

  def spare?
    !strike? && shots.first(2).sum(&:pins) == 10
  end

  def pins
    shots.sum(&:pins)
  end
end

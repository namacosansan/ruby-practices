# frozen_string_literal: true

require_relative 'frame'

class GameParser
  def initialize(input)
    @input = input
  end

  def parse
    shots = @input.split(',').map { |value| Shot.new(value.strip) }

    frames = 9.times.map do
      shot_count = shots.first.strike_mark? ? 1 : 2
      Frame.new(shots.shift(shot_count))
    end
    frames << Frame.new(shots)
  end
end

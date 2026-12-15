# frozen_string_literal: true

class Shot
  def initialize(value)
    @value = value
  end

  def strike_mark?
    @value == 'X'
  end

  def pins
    strike_mark? ? 10 : @value.to_i
  end
end

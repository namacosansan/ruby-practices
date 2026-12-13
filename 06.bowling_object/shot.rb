# frozen_string_literal: true

class Shot
  def initialize(value)
    @value = value
  end

  def strike?
    @value == 'X'
  end

  def pins
    strike? ? 10 : @value.to_i
  end
end

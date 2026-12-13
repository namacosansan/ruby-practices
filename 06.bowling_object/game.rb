# frozen_string_literal: true

class Game
  def initialize(frames)
    @frames = frames
  end

  def total_score
    last_frame = @frames.fetch(9)
    last_frame_score = last_frame.pins
    first_nine_score + last_frame_score
  end

  private

  def first_nine_score
    @frames.first(9).each_with_index.sum do |frame, index|
      frame.pins + bonus_for(frame, index)
    end
  end

  def bonus_for(frame, index)
    next_frames = @frames.drop(index + 1)
    next_shots = next_frames.flat_map(&:shots)

    if frame.strike?
      next_shots.first(2).sum(&:pins)
    elsif frame.spare?
      next_shots.first.pins
    else
      0
    end
  end
end

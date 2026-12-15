# frozen_string_literal: true

require_relative 'game_parser'
require_relative 'game'

score = ARGV[0]
frames = GameParser.new(score).parse
game = Game.new(frames)
puts game.total_score

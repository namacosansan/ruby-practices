# frozen_string_literal: true

require 'optparse'

class Option
  def parse(args)
    args.getopts('a', 'r', 'l')
  end
end
